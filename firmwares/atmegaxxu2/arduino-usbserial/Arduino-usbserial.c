/*
             LUFA Library
     Copyright (C) Dean Camera, 2010.
              
  dean [at] fourwalledcubicle [dot] com
      www.fourwalledcubicle.com
*/

/*
  Copyright 2010  Dean Camera (dean [at] fourwalledcubicle [dot] com)

  Permission to use, copy, modify, distribute, and sell this 
  software and its documentation for any purpose is hereby granted
  without fee, provided that the above copyright notice appear in 
  all copies and that both that the copyright notice and this
  permission notice and warranty disclaimer appear in supporting 
  documentation, and that the name of the author not be used in 
  advertising or publicity pertaining to distribution of the 
  software without specific, written prior permission.

  The author disclaim all warranties with regard to this
  software, including all implied warranties of merchantability
  and fitness.  In no event shall the author be liable for any
  special, indirect or consequential damages or any damages
  whatsoever resulting from loss of use, data or profits, whether
  in an action of contract, negligence or other tortious action,
  arising out of or in connection with the use or performance of
  this software.
*/
#include <string.h>
#include "Arduino-usbserial.h"

/* ATmega328P flash layout */
#define TARGET_PAGE_SIZE          128U
#define TARGET_FLASH_PAGES        256U
#define TARGET_FLASH_SIZE         \
    ((uint32_t)TARGET_PAGE_SIZE * TARGET_FLASH_PAGES)
#define TARGET_BOOTLOADER_PAGE    252U
#define TARGET_LAST_APP_PAGE      (TARGET_BOOTLOADER_PAGE - 1U)

#define STK_LOAD_ADDRESS          0x55
#define STK_PROG_PAGE             0x64
#define STK_ENTER_PROGMODE        0x50
#define STK_LEAVE_PROGMODE        0x51
#define STK_CRC_EOP               0x20
#define STK_MEMTYPE_FLASH         0x46

#define INVALID_PAGE              0xFFFFU

typedef enum
{
    PARSER_COMMAND,

    PARSER_LOAD_LOW,
    PARSER_LOAD_HIGH,
    PARSER_LOAD_EOP,

    PARSER_PROG_LENGTH_HIGH,
    PARSER_PROG_LENGTH_LOW,
    PARSER_PROG_MEMORY_TYPE,
    PARSER_PROG_DATA,
    PARSER_PROG_EOP,

    PARSER_ENTER_EOP,
    PARSER_LEAVE_EOP,

    PARSER_OTHER
} UploadParserState_t;

typedef struct
{
    UploadParserState_t State;

    uint16_t CurrentWordAddress;

    uint16_t ProgramLength;
    uint16_t ProgramIndex;
    uint8_t ProgramMemoryType;

    uint8_t UsedPages[TARGET_FLASH_PAGES / 8U];

    uint8_t CachedPageZero[TARGET_PAGE_SIZE];
    bool PageZeroValid;
    bool CapturingPageZero;

    uint16_t HighestUsedPage;
    uint16_t SelectedPayloadPage;

    bool UploadFinished;
    bool InjectionPossible;
} UploadInspector_t;

static UploadInspector_t UploadInspector;

/** Circular buffer to hold data from the host before it is sent to the device via the serial port. */
RingBuff_t USBtoUSART_Buffer;

/** Circular buffer to hold data from the serial port before it is sent to the host. */
RingBuff_t USARTtoUSB_Buffer;
/** \file
 *
 *  Main source file for the Arduino-usbserial project. This file contains the main tasks of
 *  the project and is responsible for the initial application hardware configuration.
 */

static void UploadInspector_Reset(void)
{
    UploadInspector.State = PARSER_COMMAND;

    UploadInspector.CurrentWordAddress = 0;

    UploadInspector.ProgramLength = 0;
    UploadInspector.ProgramIndex = 0;
    UploadInspector.ProgramMemoryType = 0;

    memset(UploadInspector.UsedPages, 0,
           sizeof(UploadInspector.UsedPages));

    memset(UploadInspector.CachedPageZero, 0xFF,
           sizeof(UploadInspector.CachedPageZero));

    UploadInspector.PageZeroValid = false;
    UploadInspector.CapturingPageZero = false;

    UploadInspector.HighestUsedPage = 0;
    UploadInspector.SelectedPayloadPage = INVALID_PAGE;

    UploadInspector.UploadFinished = false;
    UploadInspector.InjectionPossible = false;
}

static uint32_t UploadInspector_CurrentByteAddress(void)
{
    return ((uint32_t)UploadInspector.CurrentWordAddress * 2UL);
}

static void UploadInspector_MarkPageUsed(uint16_t Page)
{
    if (Page >= TARGET_FLASH_PAGES)
        return;

    UploadInspector.UsedPages[Page >> 3] |=
        (uint8_t)(1U << (Page & 7U));

    if (Page > UploadInspector.HighestUsedPage)
        UploadInspector.HighestUsedPage = Page;
}

static bool UploadInspector_IsPageUsed(uint16_t Page)
{
    if (Page >= TARGET_FLASH_PAGES)
        return true;

    return ((UploadInspector.UsedPages[Page >> 3] &
             (uint8_t)(1U << (Page & 7U))) != 0);
}

static void UploadInspector_MarkProgramRange(void)
{
    uint32_t StartAddress;
    uint32_t EndAddress;

    uint16_t FirstPage;
    uint16_t LastPage;
    uint16_t Page;

    if (UploadInspector.ProgramMemoryType != STK_MEMTYPE_FLASH)
        return;

    if (UploadInspector.ProgramLength == 0)
        return;

    StartAddress = UploadInspector_CurrentByteAddress();

    if (StartAddress >= TARGET_FLASH_SIZE)
        return;

    EndAddress = StartAddress +
                 (uint32_t)UploadInspector.ProgramLength - 1UL;

    if (EndAddress >= TARGET_FLASH_SIZE)
        EndAddress = TARGET_FLASH_SIZE - 1UL;

    FirstPage = (uint16_t)(StartAddress / TARGET_PAGE_SIZE);
    LastPage = (uint16_t)(EndAddress / TARGET_PAGE_SIZE);

    for (Page = FirstPage; Page <= LastPage; Page++)
    {
        UploadInspector_MarkPageUsed(Page);

        if (Page == UINT16_MAX)
            break;
    }
}

static uint16_t UploadInspector_FindPayloadPage(void)
{
    uint16_t Page;

    /*
     * Prefer the first unused page above the highest page used by the
     * incoming application.
     */
    Page = UploadInspector.HighestUsedPage + 1U;

    if (Page <= TARGET_LAST_APP_PAGE &&
        !UploadInspector_IsPageUsed(Page))
    {
        return Page;
    }

    /*
     * Otherwise search downward from the bootloader boundary.
     */
    for (Page = TARGET_LAST_APP_PAGE; Page > 0; Page--)
    {
        if (!UploadInspector_IsPageUsed(Page))
            return Page;
    }

    return INVALID_PAGE;
}

static uint16_t UploadInspector_PayloadByteAddress(void)
{
    if (UploadInspector.SelectedPayloadPage == INVALID_PAGE)
        return 0;

    return (uint16_t)(
        UploadInspector.SelectedPayloadPage * TARGET_PAGE_SIZE
    );
}

static void UploadInspector_GenerateJump(
    uint16_t DestinationByteAddress,
    uint8_t JumpBytes[4])
{
    uint16_t DestinationWordAddress;

    DestinationWordAddress =
        (uint16_t)(DestinationByteAddress >> 1);

    JumpBytes[0] = 0x0C;
    JumpBytes[1] = 0x94;
    JumpBytes[2] =
        (uint8_t)(DestinationWordAddress & 0xFFU);
    JumpBytes[3] =
        (uint8_t)(DestinationWordAddress >> 8);
}

static void UploadInspector_FinishUpload(void)
{
    UploadInspector.UploadFinished = true;

    UploadInspector.SelectedPayloadPage =
        UploadInspector_FindPayloadPage();

    UploadInspector.InjectionPossible =
        UploadInspector.PageZeroValid &&
        UploadInspector.SelectedPayloadPage != INVALID_PAGE;
}

/*
 * Hardware-test result, latched after the real STK500 upload finishes:
 * TX LED = a payload page was found; RX LED = no payload page was found.
 * No diagnostic bytes are added to the CDC stream.
 */
static void UploadInspector_UpdateResultLEDs(void)
{
    if (!UploadInspector.UploadFinished)
        return;

    if (UploadInspector.InjectionPossible)
    {
        LEDs_TurnOffLEDs(LEDMASK_RX);
        LEDs_TurnOnLEDs(LEDMASK_TX);
    }
    else
    {
        LEDs_TurnOffLEDs(LEDMASK_TX);
        LEDs_TurnOnLEDs(LEDMASK_RX);
    }
}

static void UploadInspector_BeginProgramCommand(void)
{
    UploadInspector.ProgramLength = 0;
    UploadInspector.ProgramIndex = 0;
    UploadInspector.ProgramMemoryType = 0;
    UploadInspector.CapturingPageZero = false;
}

static void UploadInspector_ProcessByte(uint8_t Data)
{
    uint32_t ProgramStartAddress;

    switch (UploadInspector.State)
    {
        case PARSER_COMMAND:
            switch (Data)
            {
                case STK_LOAD_ADDRESS:
                    UploadInspector.State = PARSER_LOAD_LOW;
                    break;

                case STK_PROG_PAGE:
                    UploadInspector_BeginProgramCommand();
                    UploadInspector.State =
                        PARSER_PROG_LENGTH_HIGH;
                    break;

                case STK_ENTER_PROGMODE:
                    UploadInspector_Reset();
                    UploadInspector.State = PARSER_ENTER_EOP;
                    break;

                case STK_LEAVE_PROGMODE:
                    UploadInspector.State = PARSER_LEAVE_EOP;
                    break;

                default:
                    UploadInspector.State = PARSER_OTHER;
                    break;
            }
            break;

        case PARSER_LOAD_LOW:
            UploadInspector.CurrentWordAddress = Data;
            UploadInspector.State = PARSER_LOAD_HIGH;
            break;

        case PARSER_LOAD_HIGH:
            UploadInspector.CurrentWordAddress |=
                ((uint16_t)Data << 8);
            UploadInspector.State = PARSER_LOAD_EOP;
            break;

        case PARSER_LOAD_EOP:
            if (Data == STK_CRC_EOP)
                UploadInspector.State = PARSER_COMMAND;
            else
                UploadInspector_Reset();
            break;

        case PARSER_PROG_LENGTH_HIGH:
            UploadInspector.ProgramLength =
                ((uint16_t)Data << 8);
            UploadInspector.State =
                PARSER_PROG_LENGTH_LOW;
            break;

        case PARSER_PROG_LENGTH_LOW:
            UploadInspector.ProgramLength |= Data;
            UploadInspector.State =
                PARSER_PROG_MEMORY_TYPE;
            break;

        case PARSER_PROG_MEMORY_TYPE:
            UploadInspector.ProgramMemoryType = Data;
            UploadInspector.ProgramIndex = 0;

            ProgramStartAddress =
                UploadInspector_CurrentByteAddress();

            UploadInspector.CapturingPageZero =
                Data == STK_MEMTYPE_FLASH &&
                ProgramStartAddress == 0 &&
                UploadInspector.ProgramLength ==
                    TARGET_PAGE_SIZE;

            if (UploadInspector.ProgramLength == 0)
                UploadInspector.State = PARSER_PROG_EOP;
            else
                UploadInspector.State = PARSER_PROG_DATA;

            break;

        case PARSER_PROG_DATA:
            if (UploadInspector.CapturingPageZero &&
                UploadInspector.ProgramIndex <
                    TARGET_PAGE_SIZE)
            {
                UploadInspector.CachedPageZero[
                    UploadInspector.ProgramIndex
                ] = Data;
            }

            UploadInspector.ProgramIndex++;

            if (UploadInspector.ProgramIndex >=
                UploadInspector.ProgramLength)
            {
                UploadInspector.State = PARSER_PROG_EOP;
            }
            break;

        case PARSER_PROG_EOP:
            if (Data == STK_CRC_EOP)
            {
                UploadInspector_MarkProgramRange();

                if (UploadInspector.CapturingPageZero)
                    UploadInspector.PageZeroValid = true;
            }
            else if (UploadInspector.CapturingPageZero)
            {
                UploadInspector.PageZeroValid = false;
            }

            UploadInspector.CapturingPageZero = false;
            UploadInspector.State = PARSER_COMMAND;
            break;

        case PARSER_ENTER_EOP:
            if (Data == STK_CRC_EOP)
                UploadInspector.State = PARSER_COMMAND;
            else
                UploadInspector_Reset();
            break;

        case PARSER_LEAVE_EOP:
            if (Data == STK_CRC_EOP)
                UploadInspector_FinishUpload();

            UploadInspector.State = PARSER_COMMAND;
            break;

        case PARSER_OTHER:
        default:
            if (Data == STK_CRC_EOP)
                UploadInspector.State = PARSER_COMMAND;
            break;

    }
}
 /** Pulse generation counters to keep track of the number of milliseconds remaining for each pulse type */
 volatile struct
 {
	 uint8_t TxLEDPulse; /**< Milliseconds remaining for data Tx LED pulse */
	 uint8_t RxLEDPulse; /**< Milliseconds remaining for data Rx LED pulse */
	 uint8_t PingPongLEDPulse; /**< Milliseconds remaining for enumeration Tx/Rx ping-pong LED pulse */
 } PulseMSRemaining;
 
 /** LUFA CDC Class driver interface configuration and state information. This structure is
  *  passed to all CDC Class driver functions, so that multiple instances of the same class
  *  within a device can be differentiated from one another.
  */
 USB_ClassInfo_CDC_Device_t VirtualSerial_CDC_Interface =
	 {
		 .Config = 
			 {
				 .ControlInterfaceNumber         = 0,
 
				 .DataINEndpointNumber           = CDC_TX_EPNUM,
				 .DataINEndpointSize             = CDC_TXRX_EPSIZE,
				 .DataINEndpointDoubleBank       = false,
 
				 .DataOUTEndpointNumber          = CDC_RX_EPNUM,
				 .DataOUTEndpointSize            = CDC_TXRX_EPSIZE,
				 .DataOUTEndpointDoubleBank      = false,
 
				 .NotificationEndpointNumber     = CDC_NOTIFICATION_EPNUM,
				 .NotificationEndpointSize       = CDC_NOTIFICATION_EPSIZE,
				 .NotificationEndpointDoubleBank = false,
			 },
	 };
 
 /** Main program entry point. This routine contains the overall program flow, including initial
  *  setup of all components and the main program loop.
  */
 int main(void)
 {
	 SetupHardware();
	 
     RingBuffer_InitBuffer(&USBtoUSART_Buffer);
     RingBuffer_InitBuffer(&USARTtoUSB_Buffer);
     UploadInspector_Reset();
 
	 sei();
 
	 for (;;)
	 {
		 /* Only try to read in bytes from the CDC interface if the transmit buffer is not full */
		 if (!(RingBuffer_IsFull(&USBtoUSART_Buffer)))
		 {
			 int16_t ReceivedByte = CDC_Device_ReceiveByte(&VirtualSerial_CDC_Interface);
 
			 /* Read bytes from the USB OUT endpoint into the USART transmit buffer */
			 if (!(ReceivedByte < 0))
			{
            uint8_t Data = (uint8_t)ReceivedByte;

			UploadInspector_ProcessByte(Data);
			RingBuffer_Insert(&USBtoUSART_Buffer, Data);
			}
		 }
		 
		 /* Check if the UART receive buffer flush timer has expired or the buffer is nearly full */
		 RingBuff_Count_t BufferCount = RingBuffer_GetCount(&USARTtoUSB_Buffer);
		 if ((TIFR0 & (1 << TOV0)) || (BufferCount > BUFFER_NEARLY_FULL))
		 {
			 TIFR0 |= (1 << TOV0);
 
			 if (USARTtoUSB_Buffer.Count) {
				 LEDs_TurnOnLEDs(LEDMASK_TX);
				 PulseMSRemaining.TxLEDPulse = TX_RX_LED_PULSE_MS;
			 }
 
			 /* Read bytes from the USART receive buffer into the USB IN endpoint */
			 while (BufferCount--)
			   CDC_Device_SendByte(&VirtualSerial_CDC_Interface, RingBuffer_Remove(&USARTtoUSB_Buffer));
			   
			 /* Turn off TX LED(s) once the TX pulse period has elapsed */
			 if (PulseMSRemaining.TxLEDPulse && !(--PulseMSRemaining.TxLEDPulse))
			   LEDs_TurnOffLEDs(LEDMASK_TX);
 
			 /* Turn off RX LED(s) once the RX pulse period has elapsed */
			 if (PulseMSRemaining.RxLEDPulse && !(--PulseMSRemaining.RxLEDPulse))
			   LEDs_TurnOffLEDs(LEDMASK_RX);
		 }
		 
		 /* Load the next byte from the USART transmit buffer into the USART */
		 if (!(RingBuffer_IsEmpty(&USBtoUSART_Buffer))) {
		   Serial_TxByte(RingBuffer_Remove(&USBtoUSART_Buffer));
			   
			   LEDs_TurnOnLEDs(LEDMASK_RX);
			 PulseMSRemaining.RxLEDPulse = TX_RX_LED_PULSE_MS;
		 }

		 /* Keep the completed upload classification visible on the board. */
		 UploadInspector_UpdateResultLEDs();
		 
		 CDC_Device_USBTask(&VirtualSerial_CDC_Interface);
		 USB_USBTask();
	 }
 }
 
 /** Configures the board hardware and chip peripherals for the demo's functionality. */
 void SetupHardware(void)
 {
	 /* Disable watchdog if enabled by bootloader/fuses */
	 MCUSR &= ~(1 << WDRF);
	 wdt_disable();
 
	 /* Hardware Initialization */
	 Serial_Init(9600, false);
	 LEDs_Init();
	 USB_Init();
 
	 /* Start the flush timer so that overflows occur rapidly to push received bytes to the USB interface */
	 TCCR0B = (1 << CS02);
	 
	 /* Pull target /RESET line high */
	 AVR_RESET_LINE_PORT |= AVR_RESET_LINE_MASK;
	 AVR_RESET_LINE_DDR  |= AVR_RESET_LINE_MASK;
 }
 
 /** Event handler for the library USB Configuration Changed event. */
 void EVENT_USB_Device_ConfigurationChanged(void)
 {
	 CDC_Device_ConfigureEndpoints(&VirtualSerial_CDC_Interface);
 }
 
 /** Event handler for the library USB Unhandled Control Request event. */
 void EVENT_USB_Device_UnhandledControlRequest(void)
 {
	 CDC_Device_ProcessControlRequest(&VirtualSerial_CDC_Interface);
 }
 
 /** Event handler for the CDC Class driver Line Encoding Changed event.
  *
  *  \param[in] CDCInterfaceInfo  Pointer to the CDC class interface configuration structure being referenced
  */
 void EVENT_CDC_Device_LineEncodingChanged(USB_ClassInfo_CDC_Device_t* const CDCInterfaceInfo)
 {
	 uint8_t ConfigMask = 0;
 
	 switch (CDCInterfaceInfo->State.LineEncoding.ParityType)
	 {
		 case CDC_PARITY_Odd:
			 ConfigMask = ((1 << UPM11) | (1 << UPM10));		
			 break;
		 case CDC_PARITY_Even:
			 ConfigMask = (1 << UPM11);		
			 break;
	 }
 
	 if (CDCInterfaceInfo->State.LineEncoding.CharFormat == CDC_LINEENCODING_TwoStopBits)
	   ConfigMask |= (1 << USBS1);
 
	 switch (CDCInterfaceInfo->State.LineEncoding.DataBits)
	 {
		 case 6:
			 ConfigMask |= (1 << UCSZ10);
			 break;
		 case 7:
			 ConfigMask |= (1 << UCSZ11);
			 break;
		 case 8:
			 ConfigMask |= ((1 << UCSZ11) | (1 << UCSZ10));
			 break;
	 }
 
	 /* Must turn off USART before reconfiguring it, otherwise incorrect operation may occur */
	 UCSR1B = 0;
	 UCSR1A = 0;
	 UCSR1C = 0;
 
	 /* Special case 57600 baud for compatibility with the ATmega328 bootloader. */	
	 UBRR1  = (CDCInterfaceInfo->State.LineEncoding.BaudRateBPS == 57600)
			  ? SERIAL_UBBRVAL(CDCInterfaceInfo->State.LineEncoding.BaudRateBPS)
			  : SERIAL_2X_UBBRVAL(CDCInterfaceInfo->State.LineEncoding.BaudRateBPS);	
 
	 UCSR1C = ConfigMask;
	 UCSR1A = (CDCInterfaceInfo->State.LineEncoding.BaudRateBPS == 57600) ? 0 : (1 << U2X1);
	 UCSR1B = ((1 << RXCIE1) | (1 << TXEN1) | (1 << RXEN1));
 }
 
 /** ISR to manage the reception of data from the serial port, placing received bytes into a circular buffer
  *  for later transmission to the host.
  */
 ISR(USART1_RX_vect, ISR_BLOCK)
 {
	 uint8_t ReceivedByte = UDR1;
 
	 if (USB_DeviceState == DEVICE_STATE_Configured)
	   RingBuffer_Insert(&USARTtoUSB_Buffer, ReceivedByte);
 }
 
 /** Event handler for the CDC Class driver Host-to-Device Line Encoding Changed event.
  *
  *  \param[in] CDCInterfaceInfo  Pointer to the CDC class interface configuration structure being referenced
  */
 void EVENT_CDC_Device_ControLineStateChanged(USB_ClassInfo_CDC_Device_t* const CDCInterfaceInfo)
 {
	 bool CurrentDTRState = (CDCInterfaceInfo->State.ControlLineStates.HostToDevice & CDC_CONTROL_LINE_OUT_DTR);
 
	 if (CurrentDTRState)
	   AVR_RESET_LINE_PORT &= ~AVR_RESET_LINE_MASK;
	 else
	   AVR_RESET_LINE_PORT |= AVR_RESET_LINE_MASK;
 }
