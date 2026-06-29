	.file	"Arduino-usbserial.c"
__SP_H__ = 0x3e
__SP_L__ = 0x3d
__SREG__ = 0x3f
__tmp_reg__ = 0
__zero_reg__ = 1
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.section	.text.RingBuffer_Insert_Unmodified,"ax",@progbits
	.type	RingBuffer_Insert_Unmodified, @function
RingBuffer_Insert_Unmodified:
.LFB76:
	.file 1 "Lib/LightweightRingBuff.h"
	.loc 1 706 0
	.cfi_startproc
.LVL0:
/* prologue: function */
/* frame size = 0 */
/* stack size = 0 */
.L__stack_usage = 0
	.loc 1 707 0
	movw r30,r24
	subi r30,-128
	sbci r31,-1
	ld r26,Z
	ldd r27,Z+1
	st X,r22
	.loc 1 709 0
	ld r26,Z
	ldd r27,Z+1
	movw r18,r26
	subi r18,-1
	sbci r19,-1
	std Z+1,r19
	st Z,r18
	cp r18,r30
	cpc r19,r31
	brne .L2
	.loc 1 710 0
	adiw r26,1+1
	st X,r25
	st -X,r24
	sbiw r26,1
.L2:
.LBB36:
	.loc 1 712 0
	in r18,__SREG__
.LVL1:
.LBB37:
.LBB38:
	.file 2 "/usr/lib/avr/include/util/atomic.h"
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL2:
/* #NOAPP */
.LBE38:
.LBE37:
	.loc 1 714 0
	movw r30,r24
	subi r30,124
	sbci r31,-1
	ld r24,Z
.LVL3:
	subi r24,lo8(-(1))
	st Z,r24
.LVL4:
.LBB39:
.LBB40:
	.loc 2 70 0
	out __SREG__,r18
	.loc 2 71 0
.LVL5:
	ret
.LBE40:
.LBE39:
.LBE36:
	.cfi_endproc
.LFE76:
	.size	RingBuffer_Insert_Unmodified, .-RingBuffer_Insert_Unmodified
	.section	.text.RingBuffer_Remove,"ax",@progbits
	.type	RingBuffer_Remove, @function
RingBuffer_Remove:
.LFB77:
	.loc 1 728 0
	.cfi_startproc
.LVL6:
/* prologue: function */
/* frame size = 0 */
/* stack size = 0 */
.L__stack_usage = 0
	.loc 1 729 0
	movw r26,r24
	subi r26,126
	sbci r27,-1
	ld r30,X+
	ld r31,X
	sbiw r26,1
	ld r18,Z+
.LVL7:
	.loc 1 731 0
	adiw r26,1
	st X,r31
	st -X,r30
	movw r20,r24
	subi r20,-128
	sbci r21,-1
	cp r30,r20
	cpc r31,r21
	brne .L5
	.loc 1 732 0
	st X+,r24
	st X,r25
.L5:
.LBB41:
	.loc 1 734 0
	in r19,__SREG__
.LVL8:
.LBB42:
.LBB43:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL9:
/* #NOAPP */
.LBE43:
.LBE42:
	.loc 1 736 0
	movw r30,r24
	subi r30,124
	sbci r31,-1
	ld r25,Z
	subi r25,lo8(-(-1))
	st Z,r25
.LVL10:
.LBB44:
.LBB45:
	.loc 2 70 0
	out __SREG__,r19
	.loc 2 71 0
.LVL11:
.LBE45:
.LBE44:
.LBE41:
	.loc 1 740 0
	mov r24,r18
.LVL12:
	ret
	.cfi_endproc
.LFE77:
	.size	RingBuffer_Remove, .-RingBuffer_Remove
	.section	.rodata
.LC0:
	.byte	32
	.byte	85
	.byte	0
	.byte	0
	.byte	32
	.byte	100
	.byte	0
	.byte	-128
	.byte	70
.LC1:
	.byte	0
	.byte	0
	.byte	-1
	.byte	-49
	.section	.text.RingBuffer_Insert,"ax",@progbits
	.type	RingBuffer_Insert, @function
RingBuffer_Insert:
.LFB75:
	.loc 1 597 0
	.cfi_startproc
.LVL13:
	push r13
.LCFI0:
	.cfi_def_cfa_offset 3
	.cfi_offset 13, -2
	push r14
.LCFI1:
	.cfi_def_cfa_offset 4
	.cfi_offset 14, -3
	push r15
.LCFI2:
	.cfi_def_cfa_offset 5
	.cfi_offset 15, -4
	push r16
.LCFI3:
	.cfi_def_cfa_offset 6
	.cfi_offset 16, -5
	push r17
.LCFI4:
	.cfi_def_cfa_offset 7
	.cfi_offset 17, -6
	push r28
.LCFI5:
	.cfi_def_cfa_offset 8
	.cfi_offset 28, -7
	push r29
.LCFI6:
	.cfi_def_cfa_offset 9
	.cfi_offset 29, -8
	in r28,__SP_L__
	in r29,__SP_H__
.LCFI7:
	.cfi_def_cfa_register 28
	sbiw r28,13
.LCFI8:
	.cfi_def_cfa_offset 22
	in __tmp_reg__,__SREG__
	cli
	out __SP_H__,r29
	out __SREG__,__tmp_reg__
	out __SP_L__,r28
/* prologue: function */
/* frame size = 13 */
/* stack size = 20 */
.L__stack_usage = 20
	.loc 1 600 0
	ldi r18,lo8(9)
	ldi r30,lo8(.LC0)
	ldi r31,hi8(.LC0)
	movw r26,r28
	adiw r26,1
	0:
	ld r0,Z+
	st X+,r0
	dec r18
	brne 0b
.LVL14:
	.loc 1 608 0
	lds r16,.LC1
	lds r17,.LC1+1
	lds r18,.LC1+2
	lds r19,.LC1+3
	std Y+10,r16
	std Y+11,r17
	std Y+12,r18
	std Y+13,r19
.LVL15:
	.loc 1 611 0
	movw r14,r24
	ldi r18,-123
	add r14,r18
	adc r15,__zero_reg__
	movw r30,r14
	ld r18,Z
	cpse r18,__zero_reg__
	rjmp .L7
	.loc 1 614 0
	cpi r22,lo8(32)
	brne .L16
.LVL16:
.LBB52:
.LBB53:
	.loc 1 616 0
	ldi r18,lo8(1)
	st Z,r18
	.loc 1 617 0
	adiw r30,1
	st Z,r18
	rjmp .L16
.LVL17:
.L7:
	mov r13,r22
	movw r20,r24
.LBE53:
.LBE52:
	.loc 1 629 0
	movw r16,r24
	subi r16,122
	sbci r17,-1
	movw r30,r16
	ld r25,Z
	mov r18,r25
	ldi r19,0
	cpi r25,lo8(9)
	brsh .L9
.LVL18:
	.loc 1 632 0
	ldi r30,lo8(1)
	ldi r31,0
	add r30,r28
	adc r31,r29
	add r30,r18
	adc r31,r19
	ld r24,Z
	cpse r22,r24
	rjmp .L10
	.loc 1 635 0
	subi r25,lo8(-(1))
	movw r30,r16
	st Z,r25
	.loc 1 636 0
	movw r24,r20
.LVL19:
.L16:
/* epilogue start */
	.loc 1 701 0
	adiw r28,13
	in __tmp_reg__,__SREG__
	cli
	out __SP_H__,r29
	out __SREG__,__tmp_reg__
	out __SP_L__,r28
	pop r29
	pop r28
	pop r17
	pop r16
	pop r15
	pop r14
	pop r13
	.loc 1 636 0
	jmp RingBuffer_Insert_Unmodified
.LVL20:
.L10:
	.loc 1 641 0
	movw r24,r20
	call RingBuffer_Insert_Unmodified
.LVL21:
	.loc 1 643 0
	ldi r31,lo8(32)
	cpse r13,r31
	rjmp .L11
	.loc 1 645 0
	ldi r24,lo8(1)
	movw r30,r16
	st Z,r24
	rjmp .L6
.LVL22:
.L9:
.LBB54:
	.loc 1 659 0
	movw r24,r18
	sbiw r24,9
	.loc 1 663 0
	subi r18,73
	sbc r19,__zero_reg__
	cpi r18,4
	cpc r19,__zero_reg__
	brsh .L15
.LVL23:
.LBB55:
	.loc 1 668 0
	subi r24,lo8(-(-64))
.LVL24:
	movw r30,r28
	add r30,r24
	adc r31,__zero_reg__
	ldd r22,Z+10
.LVL25:
.L15:
.LBE55:
	.loc 1 674 0
	movw r24,r20
	call RingBuffer_Insert_Unmodified
.LVL26:
	.loc 1 677 0
	movw r30,r16
	ld r24,Z
	subi r24,lo8(-(1))
	st Z,r24
	.loc 1 694 0
	cpi r24,lo8(-119)
	brlo .L6
.L11:
.LBE54:
	.loc 1 649 0
	movw r30,r14
	st Z,__zero_reg__
	.loc 1 650 0
	movw r30,r16
	st Z,__zero_reg__
.L6:
/* epilogue start */
	.loc 1 701 0
	adiw r28,13
	in __tmp_reg__,__SREG__
	cli
	out __SP_H__,r29
	out __SREG__,__tmp_reg__
	out __SP_L__,r28
	pop r29
	pop r28
	pop r17
	pop r16
.LVL27:
	pop r15
	pop r14
	pop r13
.LVL28:
	ret
	.cfi_endproc
.LFE75:
	.size	RingBuffer_Insert, .-RingBuffer_Insert
	.section	.text.SetupHardware,"ax",@progbits
.global	SetupHardware
	.type	SetupHardware, @function
SetupHardware:
.LFB91:
	.file 3 "Arduino-usbserial.c"
	.loc 3 142 0
	.cfi_startproc
/* prologue: function */
/* frame size = 0 */
/* stack size = 0 */
.L__stack_usage = 0
	.loc 3 144 0
	in r24,0x34
	andi r24,lo8(-9)
	out 0x34,r24
.LBB62:
.LBB63:
	.file 4 "/usr/lib/avr/include/avr/wdt.h"
	.loc 4 515 0
/* #APP */
 ;  515 "/usr/lib/avr/include/avr/wdt.h" 1
	in __tmp_reg__,__SREG__
	cli
	wdr
	lds r24,96
	ori r24,24
	sts 96,r24
	sts 96,__zero_reg__
	out __SREG__,__tmp_reg__
	
 ;  0 "" 2
.LVL29:
/* #NOAPP */
.LBE63:
.LBE62:
.LBB64:
.LBB65:
	.file 5 "../../LUFA/Drivers/Peripheral/Serial.h"
	.loc 5 102 0
	ldi r24,lo8(103)
	ldi r25,0
	sts 204+1,r25
	sts 204,r24
	.loc 5 104 0
	ldi r24,lo8(6)
	sts 202,r24
	.loc 5 105 0
	sts 200,__zero_reg__
	.loc 5 106 0
	ldi r24,lo8(24)
	sts 201,r24
	.loc 5 108 0
	sbi 0xa,3
	.loc 5 109 0
	sbi 0xb,2
.LVL30:
.LBE65:
.LBE64:
.LBB66:
.LBB67:
	.file 6 "./Board/LEDs.h"
	.loc 6 69 0
	in r24,0xa
	ori r24,lo8(48)
	out 0xa,r24
	.loc 6 70 0
	in r24,0xb
	ori r24,lo8(48)
	out 0xb,r24
.LBE67:
.LBE66:
	.loc 3 150 0
	call USB_Init
.LVL31:
	.loc 3 153 0
	ldi r24,lo8(4)
	out 0x25,r24
	.loc 3 156 0
	sbi 0xb,7
	.loc 3 157 0
	sbi 0xa,7
	ret
	.cfi_endproc
.LFE91:
	.size	SetupHardware, .-SetupHardware
	.section	.text.startup.main,"ax",@progbits
.global	main
	.type	main, @function
main:
.LFB90:
	.loc 3 81 0
	.cfi_startproc
/* prologue: function */
/* frame size = 0 */
/* stack size = 0 */
.L__stack_usage = 0
	.loc 3 82 0
	call SetupHardware
.LVL32:
	.loc 3 84 0
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	sts USBtoUSART_Buffer+133,__zero_reg__
.LVL33:
.LBB119:
.LBB120:
	.loc 1 524 0
	in r18,__SREG__
.LVL34:
.LBB121:
.LBB122:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL35:
/* #NOAPP */
.LBE122:
.LBE121:
	.loc 1 526 0
	sts USBtoUSART_Buffer+128+1,r25
	sts USBtoUSART_Buffer+128,r24
	.loc 1 527 0
	sts USBtoUSART_Buffer+130+1,r25
	sts USBtoUSART_Buffer+130,r24
.LVL36:
.LBB123:
.LBB124:
	.loc 2 70 0
	out __SREG__,r18
	.loc 2 71 0
.LVL37:
.LBE124:
.LBE123:
.LBE120:
.LBE119:
.LBB125:
.LBB126:
	.loc 1 524 0
	in r18,__SREG__
.LVL38:
.LBB127:
.LBB128:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL39:
/* #NOAPP */
.LBE128:
.LBE127:
	.loc 1 526 0
	ldi r24,lo8(USARTtoUSB_Buffer)
	ldi r25,hi8(USARTtoUSB_Buffer)
	sts USARTtoUSB_Buffer+128+1,r25
	sts USARTtoUSB_Buffer+128,r24
	.loc 1 527 0
	sts USARTtoUSB_Buffer+130+1,r25
	sts USARTtoUSB_Buffer+130,r24
.LVL40:
.LBB129:
.LBB130:
	.loc 2 70 0
	out __SREG__,r18
	.loc 2 71 0
.LVL41:
.LBE130:
.LBE129:
.LBE126:
.LBE125:
	.loc 3 89 0
/* #APP */
 ;  89 "Arduino-usbserial.c" 1
	sei
 ;  0 "" 2
/* #NOAPP */
.LBB131:
	.loc 3 111 0
	ldi r29,lo8(3)
.LVL42:
.L33:
.LBB132:
.LBB133:
.LBB134:
.LBB135:
	.loc 1 548 0
	in r25,__SREG__
.LVL43:
.LBB136:
.LBB137:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL44:
/* #NOAPP */
.LBE137:
.LBE136:
	.loc 1 550 0
	lds r24,USBtoUSART_Buffer+132
.LVL45:
.LBB138:
.LBB139:
	.loc 2 70 0
	out __SREG__,r25
	.loc 2 71 0
.LVL46:
.LBE139:
.LBE138:
.LBE135:
.LBE134:
.LBE133:
.LBE132:
	.loc 3 94 0
	cpi r24,lo8(-128)
	breq .L20
.LBB140:
	.loc 3 96 0
	ldi r24,lo8(VirtualSerial_CDC_Interface)
	ldi r25,hi8(VirtualSerial_CDC_Interface)
	call CDC_Device_ReceiveByte
.LVL47:
	.loc 3 99 0
	sbrc r25,7
	rjmp .L20
	.loc 3 100 0
	mov r22,r24
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
.LVL48:
	call RingBuffer_Insert
.LVL49:
.L20:
.LBE140:
.LBB141:
.LBB142:
.LBB143:
	.loc 1 548 0
	in r24,__SREG__
.LVL50:
.LBB144:
.LBB145:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL51:
/* #NOAPP */
.LBE145:
.LBE144:
	.loc 1 550 0
	lds r28,USARTtoUSB_Buffer+132
.LVL52:
.LBB146:
.LBB147:
	.loc 2 70 0
	out __SREG__,r24
	.loc 2 71 0
.LVL53:
.LBE147:
.LBE146:
.LBE143:
.LBE142:
.LBE141:
	.loc 3 105 0
	sbic 0x15,0
	rjmp .L22
	.loc 3 105 0 is_stmt 0 discriminator 1
	cpi r28,lo8(97)
	brlo .L23
.L22:
	.loc 3 107 0 is_stmt 1
	sbi 0x15,0
	.loc 3 109 0
	lds r24,USARTtoUSB_Buffer+132
	tst r24
	breq .L25
.LVL54:
.LBB148:
.LBB149:
	.loc 6 75 0
	cbi 0xb,5
.LVL55:
.LBE149:
.LBE148:
	.loc 3 111 0
	sts PulseMSRemaining,r29
.L25:
.LVL56:
	.loc 3 115 0
	tst r28
	breq .L45
	.loc 3 116 0
	ldi r24,lo8(USARTtoUSB_Buffer)
	ldi r25,hi8(USARTtoUSB_Buffer)
	call RingBuffer_Remove
.LVL57:
	mov r22,r24
	ldi r24,lo8(VirtualSerial_CDC_Interface)
	ldi r25,hi8(VirtualSerial_CDC_Interface)
	call CDC_Device_SendByte
.LVL58:
	subi r28,lo8(-(-1))
.LVL59:
	rjmp .L25
.LVL60:
.L45:
	.loc 3 119 0
	lds r24,PulseMSRemaining
	tst r24
	breq .L28
	.loc 3 119 0 is_stmt 0 discriminator 1
	lds r24,PulseMSRemaining
	subi r24,lo8(-(-1))
	sts PulseMSRemaining,r24
	cpse r24,__zero_reg__
	rjmp .L28
.LVL61:
.LBB150:
.LBB151:
	.loc 6 80 0 is_stmt 1
	sbi 0xb,5
.LVL62:
.L28:
.LBE151:
.LBE150:
	.loc 3 123 0
	lds r24,PulseMSRemaining+1
	tst r24
	breq .L23
	.loc 3 123 0 is_stmt 0 discriminator 1
	lds r24,PulseMSRemaining+1
	subi r24,lo8(-(-1))
	sts PulseMSRemaining+1,r24
	cpse r24,__zero_reg__
	rjmp .L23
.LVL63:
.LBB152:
.LBB153:
	.loc 6 80 0 is_stmt 1
	sbi 0xb,4
.LVL64:
.L23:
.LBE153:
.LBE152:
.LBB154:
.LBB155:
.LBB156:
.LBB157:
	.loc 1 548 0
	in r25,__SREG__
.LVL65:
.LBB158:
.LBB159:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL66:
/* #NOAPP */
.LBE159:
.LBE158:
	.loc 1 550 0
	lds r24,USBtoUSART_Buffer+132
.LVL67:
.LBB160:
.LBB161:
	.loc 2 70 0
	out __SREG__,r25
	.loc 2 71 0
.LVL68:
.LBE161:
.LBE160:
.LBE157:
.LBE156:
.LBE155:
.LBE154:
	.loc 3 128 0
	tst r24
	breq .L31
	.loc 3 129 0
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Remove
.LVL69:
.L32:
.LBB162:
.LBB163:
	.loc 5 142 0
	lds r25,200
	sbrs r25,5
	rjmp .L32
	.loc 5 143 0
	sts 206,r24
.LVL70:
.LBE163:
.LBE162:
.LBB164:
.LBB165:
	.loc 6 75 0
	cbi 0xb,4
.LVL71:
.LBE165:
.LBE164:
	.loc 3 132 0
	sts PulseMSRemaining+1,r29
.L31:
	.loc 3 135 0
	ldi r24,lo8(VirtualSerial_CDC_Interface)
	ldi r25,hi8(VirtualSerial_CDC_Interface)
	call CDC_Device_USBTask
.LVL72:
	.loc 3 136 0
	call USB_USBTask
.LVL73:
.LBE131:
	.loc 3 137 0
	rjmp .L33
	.cfi_endproc
.LFE90:
	.size	main, .-main
	.section	.text.EVENT_USB_Device_ConfigurationChanged,"ax",@progbits
.global	EVENT_USB_Device_ConfigurationChanged
	.type	EVENT_USB_Device_ConfigurationChanged, @function
EVENT_USB_Device_ConfigurationChanged:
.LFB92:
	.loc 3 162 0
	.cfi_startproc
/* prologue: function */
/* frame size = 0 */
/* stack size = 0 */
.L__stack_usage = 0
	.loc 3 163 0
	ldi r24,lo8(VirtualSerial_CDC_Interface)
	ldi r25,hi8(VirtualSerial_CDC_Interface)
	jmp CDC_Device_ConfigureEndpoints
.LVL74:
	.cfi_endproc
.LFE92:
	.size	EVENT_USB_Device_ConfigurationChanged, .-EVENT_USB_Device_ConfigurationChanged
	.section	.text.EVENT_USB_Device_UnhandledControlRequest,"ax",@progbits
.global	EVENT_USB_Device_UnhandledControlRequest
	.type	EVENT_USB_Device_UnhandledControlRequest, @function
EVENT_USB_Device_UnhandledControlRequest:
.LFB93:
	.loc 3 168 0
	.cfi_startproc
/* prologue: function */
/* frame size = 0 */
/* stack size = 0 */
.L__stack_usage = 0
	.loc 3 169 0
	ldi r24,lo8(VirtualSerial_CDC_Interface)
	ldi r25,hi8(VirtualSerial_CDC_Interface)
	jmp CDC_Device_ProcessControlRequest
.LVL75:
	.cfi_endproc
.LFE93:
	.size	EVENT_USB_Device_UnhandledControlRequest, .-EVENT_USB_Device_UnhandledControlRequest
	.section	.text.EVENT_CDC_Device_LineEncodingChanged,"ax",@progbits
.global	EVENT_CDC_Device_LineEncodingChanged
	.type	EVENT_CDC_Device_LineEncodingChanged, @function
EVENT_CDC_Device_LineEncodingChanged:
.LFB94:
	.loc 3 177 0
	.cfi_startproc
.LVL76:
	push r16
.LCFI9:
	.cfi_def_cfa_offset 3
	.cfi_offset 16, -2
	push r17
.LCFI10:
	.cfi_def_cfa_offset 4
	.cfi_offset 17, -3
	push r28
.LCFI11:
	.cfi_def_cfa_offset 5
	.cfi_offset 28, -4
/* prologue: function */
/* frame size = 0 */
/* stack size = 3 */
.L__stack_usage = 3
	movw r16,r24
.LVL77:
	.loc 3 180 0
	movw r30,r24
	ldd r24,Z+20
.LVL78:
	cpi r24,lo8(1)
	breq .L50
	cpi r24,lo8(2)
	brne .L63
.LVL79:
	.loc 3 186 0
	ldi r28,lo8(32)
	.loc 3 187 0
	rjmp .L49
.LVL80:
.L50:
	.loc 3 183 0
	ldi r28,lo8(48)
	rjmp .L49
.L63:
	.loc 3 178 0
	ldi r28,0
.LVL81:
.L49:
	.loc 3 190 0
	movw r30,r16
	ldd r24,Z+19
	cpi r24,lo8(2)
	brne .L52
	.loc 3 191 0
	ori r28,lo8(8)
.LVL82:
.L52:
	.loc 3 193 0
	movw r30,r16
	ldd r24,Z+21
	cpi r24,lo8(7)
	breq .L54
	cpi r24,lo8(8)
	breq .L55
	cpi r24,lo8(6)
	brne .L53
	.loc 3 196 0
	ori r28,lo8(2)
.LVL83:
	.loc 3 197 0
	rjmp .L53
.L54:
	.loc 3 199 0
	ori r28,lo8(4)
.LVL84:
	.loc 3 200 0
	rjmp .L53
.L55:
	.loc 3 202 0
	ori r28,lo8(6)
.LVL85:
.L53:
	.loc 3 207 0
	sts 201,__zero_reg__
	.loc 3 208 0
	sts 200,__zero_reg__
	.loc 3 209 0
	sts 202,__zero_reg__
	.loc 3 212 0
	movw r30,r16
	ldd r18,Z+15
	ldd r19,Z+16
	ldd r20,Z+17
	ldd r21,Z+18
	cp r18,__zero_reg__
	ldi r31,-31
	cpc r19,r31
	cpc r20,__zero_reg__
	cpc r21,__zero_reg__
	breq .L60
	.loc 3 212 0 is_stmt 0 discriminator 2
	movw r26,r20
	movw r24,r18
	lsr r27
	ror r26
	ror r25
	ror r24
	movw r22,r24
	movw r24,r26
	subi r22,-128
	sbci r23,123
	sbci r24,-31
	sbci r25,-1
	call __udivmodsi4
	subi r18,1
	sbc r19,__zero_reg__
	rjmp .L57
.L60:
	.loc 3 212 0
	ldi r18,lo8(16)
	ldi r19,0
.L57:
	.loc 3 212 0 discriminator 4
	sts 204+1,r19
	sts 204,r18
	.loc 3 216 0 is_stmt 1 discriminator 4
	sts 202,r28
	.loc 3 217 0 discriminator 4
	movw r30,r16
	ldd r24,Z+15
	ldd r25,Z+16
	ldd r26,Z+17
	ldd r27,Z+18
	cp r24,__zero_reg__
	sbci r25,-31
	cpc r26,__zero_reg__
	cpc r27,__zero_reg__
	breq .L61
	.loc 3 217 0 is_stmt 0
	ldi r24,lo8(2)
	rjmp .L58
.L61:
	ldi r24,0
.L58:
	.loc 3 217 0 discriminator 4
	sts 200,r24
	.loc 3 218 0 is_stmt 1 discriminator 4
	ldi r24,lo8(-104)
	sts 201,r24
/* epilogue start */
	.loc 3 219 0 discriminator 4
	pop r28
.LVL86:
	pop r17
	pop r16
.LVL87:
	ret
	.cfi_endproc
.LFE94:
	.size	EVENT_CDC_Device_LineEncodingChanged, .-EVENT_CDC_Device_LineEncodingChanged
	.section	.text.__vector_23,"ax",@progbits
.global	__vector_23
	.type	__vector_23, @function
__vector_23:
.LFB95:
	.loc 3 225 0
	.cfi_startproc
	push r1
.LCFI12:
	.cfi_def_cfa_offset 3
	.cfi_offset 1, -2
	push r0
.LCFI13:
	.cfi_def_cfa_offset 4
	.cfi_offset 0, -3
	in r0,__SREG__
	push r0
	clr __zero_reg__
	push r18
.LCFI14:
	.cfi_def_cfa_offset 5
	.cfi_offset 18, -4
	push r19
.LCFI15:
	.cfi_def_cfa_offset 6
	.cfi_offset 19, -5
	push r20
.LCFI16:
	.cfi_def_cfa_offset 7
	.cfi_offset 20, -6
	push r21
.LCFI17:
	.cfi_def_cfa_offset 8
	.cfi_offset 21, -7
	push r22
.LCFI18:
	.cfi_def_cfa_offset 9
	.cfi_offset 22, -8
	push r23
.LCFI19:
	.cfi_def_cfa_offset 10
	.cfi_offset 23, -9
	push r24
.LCFI20:
	.cfi_def_cfa_offset 11
	.cfi_offset 24, -10
	push r25
.LCFI21:
	.cfi_def_cfa_offset 12
	.cfi_offset 25, -11
	push r26
.LCFI22:
	.cfi_def_cfa_offset 13
	.cfi_offset 26, -12
	push r27
.LCFI23:
	.cfi_def_cfa_offset 14
	.cfi_offset 27, -13
	push r30
.LCFI24:
	.cfi_def_cfa_offset 15
	.cfi_offset 30, -14
	push r31
.LCFI25:
	.cfi_def_cfa_offset 16
	.cfi_offset 31, -15
/* prologue: Signal */
/* frame size = 0 */
/* stack size = 15 */
.L__stack_usage = 15
	.loc 3 226 0
	lds r22,206
.LVL88:
	.loc 3 228 0
	in r24,0x1e
	cpi r24,lo8(4)
	brne .L64
	.loc 3 229 0
	ldi r24,lo8(USARTtoUSB_Buffer)
	ldi r25,hi8(USARTtoUSB_Buffer)
	call RingBuffer_Insert
.LVL89:
.L64:
/* epilogue start */
	.loc 3 230 0
	pop r31
	pop r30
	pop r27
	pop r26
	pop r25
	pop r24
	pop r23
	pop r22
	pop r21
	pop r20
	pop r19
	pop r18
	pop r0
	out __SREG__,r0
	pop r0
	pop r1
	reti
	.cfi_endproc
.LFE95:
	.size	__vector_23, .-__vector_23
	.section	.text.EVENT_CDC_Device_ControLineStateChanged,"ax",@progbits
.global	EVENT_CDC_Device_ControLineStateChanged
	.type	EVENT_CDC_Device_ControLineStateChanged, @function
EVENT_CDC_Device_ControLineStateChanged:
.LFB96:
	.loc 3 237 0
	.cfi_startproc
.LVL90:
/* prologue: function */
/* frame size = 0 */
/* stack size = 0 */
.L__stack_usage = 0
	.loc 3 240 0
	movw r30,r24
	ldd r24,Z+13
.LVL91:
	sbrs r24,0
	rjmp .L67
	.loc 3 241 0
	cbi 0xb,7
	ret
.L67:
	.loc 3 243 0
	sbi 0xb,7
	ret
	.cfi_endproc
.LFE96:
	.size	EVENT_CDC_Device_ControLineStateChanged, .-EVENT_CDC_Device_ControLineStateChanged
.global	VirtualSerial_CDC_Interface
	.data
	.type	VirtualSerial_CDC_Interface, @object
	.size	VirtualSerial_CDC_Interface, 22
VirtualSerial_CDC_Interface:
	.byte	0
	.byte	3
	.word	64
	.byte	0
	.byte	4
	.word	64
	.byte	0
	.byte	2
	.word	8
	.byte	0
	.zero	9
	.comm	PulseMSRemaining,3,1
	.comm	USARTtoUSB_Buffer,135,1
	.comm	USBtoUSART_Buffer,135,1
	.text
.Letext0:
	.file 7 "/usr/lib/avr/include/stdint.h"
	.file 8 "../../LUFA/Drivers/USB/HighLevel/../LowLevel/Device.h"
	.file 9 "../../LUFA/Drivers/USB/Class/Device/../Common/CDC.h"
	.file 10 "../../LUFA/Drivers/USB/Class/Device/CDC.h"
	.file 11 "../../LUFA/Drivers/USB/HighLevel/../LowLevel/USBController.h"
	.file 12 "../../LUFA/Drivers/USB/HighLevel/USBTask.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0xdc8
	.word	0x2
	.long	.Ldebug_abbrev0
	.byte	0x4
	.uleb128 0x1
	.long	.LASF108
	.byte	0xc
	.long	.LASF109
	.long	.LASF110
	.long	.Ldebug_ranges0+0
	.long	0
	.long	0
	.long	.Ldebug_line0
	.uleb128 0x2
	.byte	0x1
	.byte	0x6
	.long	.LASF0
	.uleb128 0x3
	.long	.LASF2
	.byte	0x7
	.byte	0x7e
	.long	0x3b
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.long	.LASF1
	.uleb128 0x3
	.long	.LASF3
	.byte	0x7
	.byte	0x7f
	.long	0x4d
	.uleb128 0x4
	.byte	0x2
	.byte	0x5
	.string	"int"
	.uleb128 0x3
	.long	.LASF4
	.byte	0x7
	.byte	0x80
	.long	0x5f
	.uleb128 0x2
	.byte	0x2
	.byte	0x7
	.long	.LASF5
	.uleb128 0x2
	.byte	0x4
	.byte	0x5
	.long	.LASF6
	.uleb128 0x3
	.long	.LASF7
	.byte	0x7
	.byte	0x82
	.long	0x78
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.long	.LASF8
	.uleb128 0x2
	.byte	0x8
	.byte	0x5
	.long	.LASF9
	.uleb128 0x2
	.byte	0x8
	.byte	0x7
	.long	.LASF10
	.uleb128 0x2
	.byte	0x2
	.byte	0x7
	.long	.LASF11
	.uleb128 0x5
	.long	.LASF18
	.byte	0x1
	.long	0x3b
	.byte	0x8
	.byte	0x72
	.long	0xc9
	.uleb128 0x6
	.long	.LASF12
	.byte	0
	.uleb128 0x6
	.long	.LASF13
	.byte	0x1
	.uleb128 0x6
	.long	.LASF14
	.byte	0x2
	.uleb128 0x6
	.long	.LASF15
	.byte	0x3
	.uleb128 0x6
	.long	.LASF16
	.byte	0x4
	.uleb128 0x6
	.long	.LASF17
	.byte	0x5
	.byte	0
	.uleb128 0x5
	.long	.LASF19
	.byte	0x1
	.long	0x3b
	.byte	0x9
	.byte	0x9b
	.long	0xec
	.uleb128 0x6
	.long	.LASF20
	.byte	0
	.uleb128 0x6
	.long	.LASF21
	.byte	0x1
	.uleb128 0x6
	.long	.LASF22
	.byte	0x2
	.byte	0
	.uleb128 0x5
	.long	.LASF23
	.byte	0x1
	.long	0x3b
	.byte	0x9
	.byte	0xa3
	.long	0x11b
	.uleb128 0x6
	.long	.LASF24
	.byte	0
	.uleb128 0x6
	.long	.LASF25
	.byte	0x1
	.uleb128 0x6
	.long	.LASF26
	.byte	0x2
	.uleb128 0x6
	.long	.LASF27
	.byte	0x3
	.uleb128 0x6
	.long	.LASF28
	.byte	0x4
	.byte	0
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.long	.LASF29
	.uleb128 0x7
	.byte	0xd
	.byte	0xa
	.byte	0x64
	.long	0x1b7
	.uleb128 0x8
	.long	.LASF30
	.byte	0xa
	.byte	0x66
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0x8
	.long	.LASF31
	.byte	0xa
	.byte	0x68
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x1
	.uleb128 0x8
	.long	.LASF32
	.byte	0xa
	.byte	0x69
	.long	0x54
	.byte	0x2
	.byte	0x23
	.uleb128 0x2
	.uleb128 0x8
	.long	.LASF33
	.byte	0xa
	.byte	0x6a
	.long	0x1b7
	.byte	0x2
	.byte	0x23
	.uleb128 0x4
	.uleb128 0x8
	.long	.LASF34
	.byte	0xa
	.byte	0x6c
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x5
	.uleb128 0x8
	.long	.LASF35
	.byte	0xa
	.byte	0x6d
	.long	0x54
	.byte	0x2
	.byte	0x23
	.uleb128 0x6
	.uleb128 0x8
	.long	.LASF36
	.byte	0xa
	.byte	0x6e
	.long	0x1b7
	.byte	0x2
	.byte	0x23
	.uleb128 0x8
	.uleb128 0x8
	.long	.LASF37
	.byte	0xa
	.byte	0x70
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x9
	.uleb128 0x8
	.long	.LASF38
	.byte	0xa
	.byte	0x71
	.long	0x54
	.byte	0x2
	.byte	0x23
	.uleb128 0xa
	.uleb128 0x8
	.long	.LASF39
	.byte	0xa
	.byte	0x72
	.long	0x1b7
	.byte	0x2
	.byte	0x23
	.uleb128 0xc
	.byte	0
	.uleb128 0x2
	.byte	0x1
	.byte	0x2
	.long	.LASF40
	.uleb128 0x7
	.byte	0x2
	.byte	0xa
	.byte	0x78
	.long	0x1e3
	.uleb128 0x8
	.long	.LASF41
	.byte	0xa
	.byte	0x7a
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0x8
	.long	.LASF42
	.byte	0xa
	.byte	0x7d
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x1
	.byte	0
	.uleb128 0x7
	.byte	0x7
	.byte	0xa
	.byte	0x83
	.long	0x224
	.uleb128 0x8
	.long	.LASF43
	.byte	0xa
	.byte	0x85
	.long	0x6d
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0x8
	.long	.LASF44
	.byte	0xa
	.byte	0x86
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x4
	.uleb128 0x8
	.long	.LASF45
	.byte	0xa
	.byte	0x89
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x5
	.uleb128 0x8
	.long	.LASF46
	.byte	0xa
	.byte	0x8c
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x6
	.byte	0
	.uleb128 0x7
	.byte	0x9
	.byte	0xa
	.byte	0x76
	.long	0x249
	.uleb128 0x8
	.long	.LASF47
	.byte	0xa
	.byte	0x81
	.long	0x1be
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0x8
	.long	.LASF48
	.byte	0xa
	.byte	0x8d
	.long	0x1e3
	.byte	0x2
	.byte	0x23
	.uleb128 0x2
	.byte	0
	.uleb128 0x7
	.byte	0x16
	.byte	0xa
	.byte	0x62
	.long	0x26e
	.uleb128 0x8
	.long	.LASF49
	.byte	0xa
	.byte	0x73
	.long	0x26e
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0x8
	.long	.LASF50
	.byte	0xa
	.byte	0x90
	.long	0x224
	.byte	0x2
	.byte	0x23
	.uleb128 0xd
	.byte	0
	.uleb128 0x9
	.long	0x122
	.uleb128 0x3
	.long	.LASF51
	.byte	0xa
	.byte	0x93
	.long	0x249
	.uleb128 0xa
	.byte	0x87
	.byte	0x1
	.word	0x1f7
	.long	0x2e6
	.uleb128 0xb
	.long	.LASF52
	.byte	0x1
	.word	0x1f9
	.long	0x2e6
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0xc
	.string	"In"
	.byte	0x1
	.word	0x1fa
	.long	0x2f6
	.byte	0x3
	.byte	0x23
	.uleb128 0x80
	.uleb128 0xc
	.string	"Out"
	.byte	0x1
	.word	0x1fb
	.long	0x2f6
	.byte	0x3
	.byte	0x23
	.uleb128 0x82
	.uleb128 0xb
	.long	.LASF53
	.byte	0x1
	.word	0x1fc
	.long	0x30
	.byte	0x3
	.byte	0x23
	.uleb128 0x84
	.uleb128 0xb
	.long	.LASF54
	.byte	0x1
	.word	0x1fd
	.long	0x1b7
	.byte	0x3
	.byte	0x23
	.uleb128 0x85
	.uleb128 0xb
	.long	.LASF55
	.byte	0x1
	.word	0x1fe
	.long	0x30
	.byte	0x3
	.byte	0x23
	.uleb128 0x86
	.byte	0
	.uleb128 0xd
	.long	0x30
	.long	0x2f6
	.uleb128 0xe
	.long	0x8d
	.byte	0x7f
	.byte	0
	.uleb128 0xf
	.byte	0x2
	.long	0x30
	.uleb128 0x10
	.long	.LASF56
	.byte	0x1
	.word	0x1ff
	.long	0x27e
	.uleb128 0x7
	.byte	0x3
	.byte	0x3
	.byte	0x2e
	.long	0x33b
	.uleb128 0x8
	.long	.LASF57
	.byte	0x3
	.byte	0x30
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0x8
	.long	.LASF58
	.byte	0x3
	.byte	0x31
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x1
	.uleb128 0x8
	.long	.LASF59
	.byte	0x3
	.byte	0x32
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x2
	.byte	0
	.uleb128 0x11
	.long	.LASF62
	.byte	0x2
	.byte	0x44
	.byte	0x1
	.byte	0x3
	.long	0x354
	.uleb128 0x12
	.string	"__s"
	.byte	0x2
	.byte	0x44
	.long	0x354
	.byte	0
	.uleb128 0xf
	.byte	0x2
	.long	0x35a
	.uleb128 0x9
	.long	0x30
	.uleb128 0x13
	.long	.LASF111
	.byte	0x2
	.byte	0x30
	.byte	0x1
	.long	0x30
	.byte	0x3
	.uleb128 0x14
	.long	.LASF76
	.byte	0x1
	.word	0x220
	.byte	0x1
	.long	0x30
	.byte	0x3
	.long	0x3b1
	.uleb128 0x15
	.long	.LASF52
	.byte	0x1
	.word	0x220
	.long	0x3b7
	.uleb128 0x16
	.long	.LASF53
	.byte	0x1
	.word	0x222
	.long	0x30
	.uleb128 0x17
	.uleb128 0x16
	.long	.LASF60
	.byte	0x1
	.word	0x224
	.long	0x30
	.uleb128 0x16
	.long	.LASF61
	.byte	0x1
	.word	0x224
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0xf
	.byte	0x2
	.long	0x2fc
	.uleb128 0x9
	.long	0x3b1
	.uleb128 0x18
	.long	.LASF63
	.byte	0x1
	.word	0x253
	.byte	0x1
	.byte	0x3
	.long	0x43b
	.uleb128 0x15
	.long	.LASF52
	.byte	0x1
	.word	0x253
	.long	0x3b7
	.uleb128 0x15
	.long	.LASF64
	.byte	0x1
	.word	0x254
	.long	0x35a
	.uleb128 0x16
	.long	.LASF65
	.byte	0x1
	.word	0x258
	.long	0x44b
	.uleb128 0x16
	.long	.LASF66
	.byte	0x1
	.word	0x259
	.long	0x35a
	.uleb128 0x16
	.long	.LASF67
	.byte	0x1
	.word	0x25d
	.long	0x450
	.uleb128 0x16
	.long	.LASF68
	.byte	0x1
	.word	0x260
	.long	0x465
	.uleb128 0x16
	.long	.LASF69
	.byte	0x1
	.word	0x261
	.long	0x35a
	.uleb128 0x17
	.uleb128 0x16
	.long	.LASF70
	.byte	0x1
	.word	0x293
	.long	0x54
	.uleb128 0x17
	.uleb128 0x16
	.long	.LASF71
	.byte	0x1
	.word	0x29b
	.long	0x30
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0xd
	.long	0x35a
	.long	0x44b
	.uleb128 0xe
	.long	0x8d
	.byte	0x8
	.byte	0
	.uleb128 0x9
	.long	0x43b
	.uleb128 0x9
	.long	0x54
	.uleb128 0xd
	.long	0x35a
	.long	0x465
	.uleb128 0xe
	.long	0x8d
	.byte	0x3
	.byte	0
	.uleb128 0x9
	.long	0x455
	.uleb128 0x18
	.long	.LASF72
	.byte	0x4
	.word	0x1ec
	.byte	0x1
	.byte	0x3
	.long	0x487
	.uleb128 0x17
	.uleb128 0x16
	.long	.LASF73
	.byte	0x4
	.word	0x202
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x11
	.long	.LASF74
	.byte	0x5
	.byte	0x8c
	.byte	0x1
	.byte	0x3
	.long	0x4a0
	.uleb128 0x19
	.long	.LASF75
	.byte	0x5
	.byte	0x8c
	.long	0x4a0
	.byte	0
	.uleb128 0x9
	.long	0x11b
	.uleb128 0x14
	.long	.LASF77
	.byte	0x1
	.word	0x234
	.byte	0x1
	.long	0x1b7
	.byte	0x3
	.long	0x4c4
	.uleb128 0x15
	.long	.LASF52
	.byte	0x1
	.word	0x234
	.long	0x3b7
	.byte	0
	.uleb128 0x14
	.long	.LASF78
	.byte	0x1
	.word	0x245
	.byte	0x1
	.long	0x1b7
	.byte	0x3
	.long	0x4e3
	.uleb128 0x15
	.long	.LASF52
	.byte	0x1
	.word	0x245
	.long	0x3b7
	.byte	0
	.uleb128 0x11
	.long	.LASF79
	.byte	0x5
	.byte	0x63
	.byte	0x1
	.byte	0x3
	.long	0x507
	.uleb128 0x19
	.long	.LASF80
	.byte	0x5
	.byte	0x63
	.long	0x507
	.uleb128 0x19
	.long	.LASF81
	.byte	0x5
	.byte	0x64
	.long	0x50c
	.byte	0
	.uleb128 0x9
	.long	0x6d
	.uleb128 0x9
	.long	0x1b7
	.uleb128 0x1a
	.long	.LASF112
	.byte	0x1
	.word	0x2c0
	.byte	0x1
	.long	.LFB76
	.long	.LFE76
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0x5a1
	.uleb128 0x1b
	.long	.LASF52
	.byte	0x1
	.word	0x2c0
	.long	0x3b7
	.long	.LLST0
	.uleb128 0x1c
	.long	.LASF64
	.byte	0x1
	.word	0x2c1
	.long	0x35a
	.byte	0x1
	.byte	0x66
	.uleb128 0x1d
	.long	.LBB36
	.long	.LBE36
	.uleb128 0x1e
	.long	.LASF60
	.byte	0x1
	.word	0x2c8
	.long	0x30
	.long	.LLST1
	.uleb128 0x1e
	.long	.LASF61
	.byte	0x1
	.word	0x2c8
	.long	0x30
	.long	.LLST2
	.uleb128 0x1f
	.long	0x35f
	.long	.LBB37
	.long	.LBE37
	.byte	0x1
	.word	0x2c8
	.uleb128 0x20
	.long	0x33b
	.long	.LBB39
	.long	.LBE39
	.byte	0x1
	.word	0x2c8
	.uleb128 0x21
	.long	0x348
	.byte	0x6
	.byte	0xf2
	.long	.Ldebug_info0+1362
	.sleb128 0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x22
	.long	.LASF113
	.byte	0x1
	.word	0x2d7
	.byte	0x1
	.long	0x30
	.long	.LFB77
	.long	.LFE77
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0x635
	.uleb128 0x1b
	.long	.LASF52
	.byte	0x1
	.word	0x2d7
	.long	0x3b7
	.long	.LLST3
	.uleb128 0x23
	.long	.LASF64
	.byte	0x1
	.word	0x2d9
	.long	0x30
	.byte	0x1
	.byte	0x62
	.uleb128 0x1d
	.long	.LBB41
	.long	.LBE41
	.uleb128 0x1e
	.long	.LASF60
	.byte	0x1
	.word	0x2de
	.long	0x30
	.long	.LLST4
	.uleb128 0x1e
	.long	.LASF61
	.byte	0x1
	.word	0x2de
	.long	0x30
	.long	.LLST5
	.uleb128 0x1f
	.long	0x35f
	.long	.LBB42
	.long	.LBE42
	.byte	0x1
	.word	0x2de
	.uleb128 0x20
	.long	0x33b
	.long	.LBB44
	.long	.LBE44
	.byte	0x1
	.word	0x2de
	.uleb128 0x21
	.long	0x348
	.byte	0x6
	.byte	0xf2
	.long	.Ldebug_info0+1510
	.sleb128 0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x24
	.long	0x3bc
	.long	.LFB75
	.long	.LFE75
	.long	.LLST6
	.byte	0x1
	.long	0x723
	.uleb128 0x25
	.long	0x3ca
	.long	.LLST7
	.uleb128 0x25
	.long	0x3d6
	.long	.LLST8
	.uleb128 0x26
	.long	0x3e2
	.byte	0x2
	.byte	0x8c
	.sleb128 1
	.uleb128 0x27
	.long	0x3ee
	.byte	0x9
	.uleb128 0x27
	.long	0x3fa
	.byte	0x40
	.uleb128 0x26
	.long	0x406
	.byte	0x2
	.byte	0x8c
	.sleb128 10
	.uleb128 0x27
	.long	0x412
	.byte	0x4
	.uleb128 0x28
	.long	.LBB52
	.long	.LBE52
	.long	0x6c2
	.uleb128 0x25
	.long	0x3d6
	.long	.LLST9
	.uleb128 0x25
	.long	0x3ca
	.long	.LLST10
	.uleb128 0x1d
	.long	.LBB53
	.long	.LBE53
	.uleb128 0x29
	.long	0x3e2
	.uleb128 0x29
	.long	0x3ee
	.uleb128 0x29
	.long	0x3fa
	.uleb128 0x29
	.long	0x406
	.uleb128 0x29
	.long	0x412
	.byte	0
	.byte	0
	.uleb128 0x28
	.long	.LBB54
	.long	.LBE54
	.long	0x702
	.uleb128 0x29
	.long	0x41f
	.uleb128 0x28
	.long	.LBB55
	.long	.LBE55
	.long	0x6eb
	.uleb128 0x2a
	.long	0x42c
	.long	.LLST11
	.byte	0
	.uleb128 0x2b
	.long	.LVL26
	.long	0x511
	.uleb128 0x2c
	.byte	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.byte	0x3
	.byte	0x80
	.sleb128 -134
	.byte	0
	.byte	0
	.uleb128 0x2d
	.long	.LVL20
	.byte	0x1
	.long	0x511
	.uleb128 0x2b
	.long	.LVL21
	.long	0x511
	.uleb128 0x2c
	.byte	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.byte	0x3
	.byte	0x80
	.sleb128 -134
	.byte	0
	.byte	0
	.uleb128 0x2e
	.long	.LASF114
	.byte	0x6
	.byte	0x43
	.byte	0x1
	.byte	0x3
	.uleb128 0x2f
	.byte	0x1
	.long	.LASF88
	.byte	0x3
	.byte	0x8d
	.byte	0x1
	.long	.LFB91
	.long	.LFE91
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0x7a8
	.uleb128 0x30
	.long	0x46a
	.long	.LBB62
	.long	.LBE62
	.byte	0x3
	.byte	0x91
	.long	0x769
	.uleb128 0x1d
	.long	.LBB63
	.long	.LBE63
	.uleb128 0x29
	.long	0x479
	.byte	0
	.byte	0
	.uleb128 0x30
	.long	0x4e3
	.long	.LBB64
	.long	.LBE64
	.byte	0x3
	.byte	0x94
	.long	0x78f
	.uleb128 0x25
	.long	0x4f0
	.long	.LLST12
	.uleb128 0x25
	.long	0x4fb
	.long	.LLST13
	.byte	0
	.uleb128 0x31
	.long	0x723
	.long	.LBB66
	.long	.LBE66
	.byte	0x3
	.byte	0x95
	.uleb128 0x32
	.long	.LVL31
	.long	0xd6e
	.byte	0
	.uleb128 0x18
	.long	.LASF82
	.byte	0x1
	.word	0x20a
	.byte	0x1
	.byte	0x3
	.long	0x7dd
	.uleb128 0x15
	.long	.LASF52
	.byte	0x1
	.word	0x20a
	.long	0x3b7
	.uleb128 0x17
	.uleb128 0x16
	.long	.LASF60
	.byte	0x1
	.word	0x20c
	.long	0x30
	.uleb128 0x16
	.long	.LASF61
	.byte	0x1
	.word	0x20c
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x11
	.long	.LASF83
	.byte	0x6
	.byte	0x49
	.byte	0x1
	.byte	0x3
	.long	0x7f6
	.uleb128 0x19
	.long	.LASF84
	.byte	0x6
	.byte	0x49
	.long	0x35a
	.byte	0
	.uleb128 0x11
	.long	.LASF85
	.byte	0x6
	.byte	0x4e
	.byte	0x1
	.byte	0x3
	.long	0x80f
	.uleb128 0x19
	.long	.LASF84
	.byte	0x6
	.byte	0x4e
	.long	0x35a
	.byte	0
	.uleb128 0x33
	.byte	0x1
	.long	.LASF115
	.byte	0x3
	.byte	0x50
	.byte	0x1
	.long	0x4d
	.byte	0x1
	.long	.LFB90
	.long	.LFE90
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0xbfa
	.uleb128 0x30
	.long	0x7a8
	.long	.LBB119
	.long	.LBE119
	.byte	0x3
	.byte	0x56
	.long	0x88d
	.uleb128 0x34
	.long	0x7b6
	.uleb128 0x1d
	.long	.LBB120
	.long	.LBE120
	.uleb128 0x2a
	.long	0x7c3
	.long	.LLST14
	.uleb128 0x2a
	.long	0x7cf
	.long	.LLST15
	.uleb128 0x1f
	.long	0x35f
	.long	.LBB121
	.long	.LBE121
	.byte	0x1
	.word	0x20c
	.uleb128 0x20
	.long	0x33b
	.long	.LBB123
	.long	.LBE123
	.byte	0x1
	.word	0x20c
	.uleb128 0x25
	.long	0x348
	.long	.LLST16
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x30
	.long	0x7a8
	.long	.LBB125
	.long	.LBE125
	.byte	0x3
	.byte	0x57
	.long	0x8ec
	.uleb128 0x34
	.long	0x7b6
	.uleb128 0x1d
	.long	.LBB126
	.long	.LBE126
	.uleb128 0x2a
	.long	0x7c3
	.long	.LLST17
	.uleb128 0x2a
	.long	0x7cf
	.long	.LLST18
	.uleb128 0x1f
	.long	0x35f
	.long	.LBB127
	.long	.LBE127
	.byte	0x1
	.word	0x20c
	.uleb128 0x20
	.long	0x33b
	.long	.LBB129
	.long	.LBE129
	.byte	0x1
	.word	0x20c
	.uleb128 0x25
	.long	0x348
	.long	.LLST19
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x28
	.long	.LBB131
	.long	.LBE131
	.long	0xbf0
	.uleb128 0x35
	.long	.LASF86
	.byte	0x3
	.byte	0x68
	.long	0x30
	.long	.LLST20
	.uleb128 0x30
	.long	0x4a5
	.long	.LBB132
	.long	.LBE132
	.byte	0x3
	.byte	0x5e
	.long	0x990
	.uleb128 0x34
	.long	0x4b7
	.uleb128 0x20
	.long	0x36c
	.long	.LBB133
	.long	.LBE133
	.byte	0x1
	.word	0x236
	.uleb128 0x34
	.long	0x37e
	.uleb128 0x1d
	.long	.LBB134
	.long	.LBE134
	.uleb128 0x2a
	.long	0x38a
	.long	.LLST21
	.uleb128 0x1d
	.long	.LBB135
	.long	.LBE135
	.uleb128 0x2a
	.long	0x397
	.long	.LLST22
	.uleb128 0x2a
	.long	0x3a3
	.long	.LLST23
	.uleb128 0x1f
	.long	0x35f
	.long	.LBB136
	.long	.LBE136
	.byte	0x1
	.word	0x224
	.uleb128 0x20
	.long	0x33b
	.long	.LBB138
	.long	.LBE138
	.byte	0x1
	.word	0x224
	.uleb128 0x25
	.long	0x348
	.long	.LLST24
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x28
	.long	.LBB140
	.long	.LBE140
	.long	0x9e1
	.uleb128 0x35
	.long	.LASF87
	.byte	0x3
	.byte	0x60
	.long	0x42
	.long	.LLST25
	.uleb128 0x36
	.long	.LVL47
	.long	0xd7c
	.long	0x9c8
	.uleb128 0x2c
	.byte	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.byte	0x5
	.byte	0x3
	.long	VirtualSerial_CDC_Interface
	.byte	0
	.uleb128 0x2b
	.long	.LVL49
	.long	0x3bc
	.uleb128 0x2c
	.byte	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.byte	0x5
	.byte	0x3
	.long	USBtoUSART_Buffer
	.byte	0
	.byte	0
	.uleb128 0x30
	.long	0x36c
	.long	.LBB141
	.long	.LBE141
	.byte	0x3
	.byte	0x68
	.long	0xa53
	.uleb128 0x34
	.long	0x37e
	.uleb128 0x1d
	.long	.LBB142
	.long	.LBE142
	.uleb128 0x2a
	.long	0x38a
	.long	.LLST26
	.uleb128 0x1d
	.long	.LBB143
	.long	.LBE143
	.uleb128 0x2a
	.long	0x397
	.long	.LLST27
	.uleb128 0x2a
	.long	0x3a3
	.long	.LLST28
	.uleb128 0x1f
	.long	0x35f
	.long	.LBB144
	.long	.LBE144
	.byte	0x1
	.word	0x224
	.uleb128 0x20
	.long	0x33b
	.long	.LBB146
	.long	.LBE146
	.byte	0x1
	.word	0x224
	.uleb128 0x25
	.long	0x348
	.long	.LLST29
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x30
	.long	0x7dd
	.long	.LBB148
	.long	.LBE148
	.byte	0x3
	.byte	0x6e
	.long	0xa70
	.uleb128 0x25
	.long	0x7ea
	.long	.LLST30
	.byte	0
	.uleb128 0x30
	.long	0x7f6
	.long	.LBB150
	.long	.LBE150
	.byte	0x3
	.byte	0x78
	.long	0xa8d
	.uleb128 0x25
	.long	0x803
	.long	.LLST31
	.byte	0
	.uleb128 0x30
	.long	0x7f6
	.long	.LBB152
	.long	.LBE152
	.byte	0x3
	.byte	0x7c
	.long	0xaaa
	.uleb128 0x25
	.long	0x803
	.long	.LLST32
	.byte	0
	.uleb128 0x30
	.long	0x4c4
	.long	.LBB154
	.long	.LBE154
	.byte	0x3
	.byte	0x80
	.long	0xb3c
	.uleb128 0x34
	.long	0x4d6
	.uleb128 0x20
	.long	0x36c
	.long	.LBB155
	.long	.LBE155
	.byte	0x1
	.word	0x247
	.uleb128 0x21
	.long	0x37e
	.byte	0x6
	.byte	0x3
	.long	USBtoUSART_Buffer
	.byte	0x9f
	.uleb128 0x1d
	.long	.LBB156
	.long	.LBE156
	.uleb128 0x2a
	.long	0x38a
	.long	.LLST33
	.uleb128 0x1d
	.long	.LBB157
	.long	.LBE157
	.uleb128 0x2a
	.long	0x397
	.long	.LLST34
	.uleb128 0x2a
	.long	0x3a3
	.long	.LLST35
	.uleb128 0x1f
	.long	0x35f
	.long	.LBB158
	.long	.LBE158
	.byte	0x1
	.word	0x224
	.uleb128 0x20
	.long	0x33b
	.long	.LBB160
	.long	.LBE160
	.byte	0x1
	.word	0x224
	.uleb128 0x21
	.long	0x348
	.byte	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2809
	.sleb128 0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x30
	.long	0x487
	.long	.LBB162
	.long	.LBE162
	.byte	0x3
	.byte	0x81
	.long	0xb59
	.uleb128 0x25
	.long	0x494
	.long	.LLST36
	.byte	0
	.uleb128 0x30
	.long	0x7dd
	.long	.LBB164
	.long	.LBE164
	.byte	0x3
	.byte	0x83
	.long	0xb76
	.uleb128 0x25
	.long	0x7ea
	.long	.LLST37
	.byte	0
	.uleb128 0x36
	.long	.LVL57
	.long	0x5a1
	.long	0xb92
	.uleb128 0x2c
	.byte	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.byte	0x5
	.byte	0x3
	.long	USARTtoUSB_Buffer
	.byte	0
	.uleb128 0x36
	.long	.LVL58
	.long	0xd8a
	.long	0xbae
	.uleb128 0x2c
	.byte	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.byte	0x5
	.byte	0x3
	.long	VirtualSerial_CDC_Interface
	.byte	0
	.uleb128 0x36
	.long	.LVL69
	.long	0x5a1
	.long	0xbca
	.uleb128 0x2c
	.byte	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.byte	0x5
	.byte	0x3
	.long	USBtoUSART_Buffer
	.byte	0
	.uleb128 0x36
	.long	.LVL72
	.long	0xd97
	.long	0xbe6
	.uleb128 0x2c
	.byte	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.byte	0x5
	.byte	0x3
	.long	VirtualSerial_CDC_Interface
	.byte	0
	.uleb128 0x32
	.long	.LVL73
	.long	0xda4
	.byte	0
	.uleb128 0x32
	.long	.LVL32
	.long	0x72c
	.byte	0
	.uleb128 0x2f
	.byte	0x1
	.long	.LASF89
	.byte	0x3
	.byte	0xa1
	.byte	0x1
	.long	.LFB92
	.long	.LFE92
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0xc2e
	.uleb128 0x37
	.long	.LVL74
	.byte	0x1
	.long	0xdb1
	.uleb128 0x2c
	.byte	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.byte	0x5
	.byte	0x3
	.long	VirtualSerial_CDC_Interface
	.byte	0
	.byte	0
	.uleb128 0x2f
	.byte	0x1
	.long	.LASF90
	.byte	0x3
	.byte	0xa7
	.byte	0x1
	.long	.LFB93
	.long	.LFE93
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0xc62
	.uleb128 0x37
	.long	.LVL75
	.byte	0x1
	.long	0xdbe
	.uleb128 0x2c
	.byte	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.byte	0x5
	.byte	0x3
	.long	VirtualSerial_CDC_Interface
	.byte	0
	.byte	0
	.uleb128 0x38
	.byte	0x1
	.long	.LASF91
	.byte	0x3
	.byte	0xb0
	.byte	0x1
	.long	.LFB94
	.long	.LFE94
	.long	.LLST38
	.byte	0x1
	.long	0xc9b
	.uleb128 0x39
	.long	.LASF92
	.byte	0x3
	.byte	0xb0
	.long	0xca1
	.long	.LLST39
	.uleb128 0x35
	.long	.LASF93
	.byte	0x3
	.byte	0xb2
	.long	0x30
	.long	.LLST40
	.byte	0
	.uleb128 0xf
	.byte	0x2
	.long	0x273
	.uleb128 0x9
	.long	0xc9b
	.uleb128 0x38
	.byte	0x1
	.long	.LASF94
	.byte	0x3
	.byte	0xe0
	.byte	0x1
	.long	.LFB95
	.long	.LFE95
	.long	.LLST41
	.byte	0x1
	.long	0xce8
	.uleb128 0x35
	.long	.LASF87
	.byte	0x3
	.byte	0xe2
	.long	0x30
	.long	.LLST42
	.uleb128 0x2b
	.long	.LVL89
	.long	0x3bc
	.uleb128 0x2c
	.byte	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.byte	0x5
	.byte	0x3
	.long	USARTtoUSB_Buffer
	.byte	0
	.byte	0
	.uleb128 0x2f
	.byte	0x1
	.long	.LASF95
	.byte	0x3
	.byte	0xec
	.byte	0x1
	.long	.LFB96
	.long	.LFE96
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0xd21
	.uleb128 0x39
	.long	.LASF92
	.byte	0x3
	.byte	0xec
	.long	0xca1
	.long	.LLST43
	.uleb128 0x35
	.long	.LASF96
	.byte	0x3
	.byte	0xee
	.long	0x1b7
	.long	.LLST44
	.byte	0
	.uleb128 0x3a
	.long	.LASF97
	.byte	0x3
	.byte	0x28
	.long	0x2fc
	.byte	0x1
	.byte	0x5
	.byte	0x3
	.long	USBtoUSART_Buffer
	.uleb128 0x3a
	.long	.LASF98
	.byte	0x3
	.byte	0x2b
	.long	0x2fc
	.byte	0x1
	.byte	0x5
	.byte	0x3
	.long	USARTtoUSB_Buffer
	.uleb128 0x3a
	.long	.LASF99
	.byte	0x3
	.byte	0x33
	.long	0xd57
	.byte	0x1
	.byte	0x5
	.byte	0x3
	.long	PulseMSRemaining
	.uleb128 0x3b
	.long	0x308
	.uleb128 0x3a
	.long	.LASF100
	.byte	0x3
	.byte	0x39
	.long	0x273
	.byte	0x1
	.byte	0x5
	.byte	0x3
	.long	VirtualSerial_CDC_Interface
	.uleb128 0x3c
	.byte	0x1
	.byte	0x1
	.long	.LASF101
	.long	.LASF101
	.byte	0xb
	.word	0x123
	.uleb128 0x3c
	.byte	0x1
	.byte	0x1
	.long	.LASF102
	.long	.LASF102
	.byte	0xa
	.word	0x106
	.uleb128 0x3d
	.byte	0x1
	.byte	0x1
	.long	.LASF103
	.long	.LASF103
	.byte	0xa
	.byte	0xe9
	.uleb128 0x3d
	.byte	0x1
	.byte	0x1
	.long	.LASF104
	.long	.LASF104
	.byte	0xa
	.byte	0xac
	.uleb128 0x3d
	.byte	0x1
	.byte	0x1
	.long	.LASF105
	.long	.LASF105
	.byte	0xc
	.byte	0xb2
	.uleb128 0x3d
	.byte	0x1
	.byte	0x1
	.long	.LASF106
	.long	.LASF106
	.byte	0xa
	.byte	0x9e
	.uleb128 0x3d
	.byte	0x1
	.byte	0x1
	.long	.LASF107
	.long	.LASF107
	.byte	0xa
	.byte	0xa5
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1b
	.uleb128 0xe
	.uleb128 0x55
	.uleb128 0x6
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x10
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x4
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xa
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xa
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xa
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0xc
	.uleb128 0x20
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0xc
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x20
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x27
	.uleb128 0xc
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x20
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0xb
	.byte	0x1
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x27
	.uleb128 0xc
	.uleb128 0x20
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1a
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x27
	.uleb128 0xc
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x40
	.uleb128 0xa
	.uleb128 0x2117
	.uleb128 0xc
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1b
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x1c
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0xa
	.byte	0
	.byte	0
	.uleb128 0x1d
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.byte	0
	.byte	0
	.uleb128 0x1e
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x1f
	.uleb128 0x1d
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x20
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x21
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0xa
	.byte	0
	.byte	0
	.uleb128 0x22
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x27
	.uleb128 0xc
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x40
	.uleb128 0xa
	.uleb128 0x2117
	.uleb128 0xc
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x23
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0xa
	.byte	0
	.byte	0
	.uleb128 0x24
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x40
	.uleb128 0x6
	.uleb128 0x2117
	.uleb128 0xc
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x25
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x26
	.uleb128 0x34
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0xa
	.byte	0
	.byte	0
	.uleb128 0x27
	.uleb128 0x34
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x28
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x29
	.uleb128 0x34
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2a
	.uleb128 0x34
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x2b
	.uleb128 0x4109
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2c
	.uleb128 0x410a
	.byte	0
	.uleb128 0x2
	.uleb128 0xa
	.uleb128 0x2111
	.uleb128 0xa
	.byte	0
	.byte	0
	.uleb128 0x2d
	.uleb128 0x4109
	.byte	0
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x2115
	.uleb128 0xc
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2e
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0xc
	.uleb128 0x20
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x2f
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0xc
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0xc
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x40
	.uleb128 0xa
	.uleb128 0x2117
	.uleb128 0xc
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x30
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x31
	.uleb128 0x1d
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x32
	.uleb128 0x4109
	.byte	0
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x33
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0xc
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0xc
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x87
	.uleb128 0xc
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x40
	.uleb128 0xa
	.uleb128 0x2117
	.uleb128 0xc
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x34
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x35
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x36
	.uleb128 0x4109
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x37
	.uleb128 0x4109
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x2115
	.uleb128 0xc
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x38
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0xc
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0xc
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x40
	.uleb128 0x6
	.uleb128 0x2117
	.uleb128 0xc
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x39
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x3a
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0xc
	.uleb128 0x2
	.uleb128 0xa
	.byte	0
	.byte	0
	.uleb128 0x3b
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3c
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0xc
	.uleb128 0x3c
	.uleb128 0xc
	.uleb128 0x2007
	.uleb128 0xe
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x3d
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0xc
	.uleb128 0x3c
	.uleb128 0xc
	.uleb128 0x2007
	.uleb128 0xe
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_loc,"",@progbits
.Ldebug_loc0:
.LLST0:
	.long	.LVL0
	.long	.LVL3
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.long	.LVL3
	.long	.LFE76
	.word	0x4
	.byte	0x8e
	.sleb128 -132
	.byte	0x9f
	.long	0
	.long	0
.LLST1:
	.long	.LVL1
	.long	.LVL5
	.word	0x1
	.byte	0x62
	.long	0
	.long	0
.LLST2:
	.long	.LVL2
	.long	.LVL4
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL4
	.long	.LFE76
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST3:
	.long	.LVL6
	.long	.LVL12
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.long	.LVL12
	.long	.LFE77
	.word	0x4
	.byte	0x8e
	.sleb128 -132
	.byte	0x9f
	.long	0
	.long	0
.LLST4:
	.long	.LVL8
	.long	.LVL11
	.word	0x1
	.byte	0x63
	.long	0
	.long	0
.LLST5:
	.long	.LVL9
	.long	.LVL10
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL10
	.long	.LFE77
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST6:
	.long	.LFB75
	.long	.LCFI0
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.long	.LCFI0
	.long	.LCFI1
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 3
	.long	.LCFI1
	.long	.LCFI2
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 4
	.long	.LCFI2
	.long	.LCFI3
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 5
	.long	.LCFI3
	.long	.LCFI4
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 6
	.long	.LCFI4
	.long	.LCFI5
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 7
	.long	.LCFI5
	.long	.LCFI6
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 8
	.long	.LCFI6
	.long	.LCFI7
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 9
	.long	.LCFI7
	.long	.LCFI8
	.word	0x2
	.byte	0x8c
	.sleb128 9
	.long	.LCFI8
	.long	.LFE75
	.word	0x2
	.byte	0x8c
	.sleb128 22
	.long	0
	.long	0
.LLST7:
	.long	.LVL13
	.long	.LVL18
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.long	.LVL18
	.long	.LVL19
	.word	0x6
	.byte	0x64
	.byte	0x93
	.uleb128 0x1
	.byte	0x65
	.byte	0x93
	.uleb128 0x1
	.long	.LVL19
	.long	.LVL20-1
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.long	.LVL20-1
	.long	.LVL20
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	.LVL20
	.long	.LVL21-1
	.word	0x6
	.byte	0x64
	.byte	0x93
	.uleb128 0x1
	.byte	0x65
	.byte	0x93
	.uleb128 0x1
	.long	.LVL21-1
	.long	.LVL22
	.word	0x4
	.byte	0x80
	.sleb128 -134
	.byte	0x9f
	.long	.LVL22
	.long	.LVL26-1
	.word	0x6
	.byte	0x64
	.byte	0x93
	.uleb128 0x1
	.byte	0x65
	.byte	0x93
	.uleb128 0x1
	.long	.LVL26-1
	.long	.LVL27
	.word	0x4
	.byte	0x80
	.sleb128 -134
	.byte	0x9f
	.long	.LVL27
	.long	.LFE75
	.word	0x4
	.byte	0x8e
	.sleb128 -134
	.byte	0x9f
	.long	0
	.long	0
.LLST8:
	.long	.LVL13
	.long	.LVL18
	.word	0x1
	.byte	0x66
	.long	.LVL18
	.long	.LVL19
	.word	0x1
	.byte	0x5d
	.long	.LVL19
	.long	.LVL20-1
	.word	0x1
	.byte	0x66
	.long	.LVL20-1
	.long	.LVL20
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x66
	.byte	0x9f
	.long	.LVL20
	.long	.LVL28
	.word	0x1
	.byte	0x5d
	.long	.LVL28
	.long	.LFE75
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x66
	.byte	0x9f
	.long	0
	.long	0
.LLST9:
	.long	.LVL16
	.long	.LVL17
	.word	0x3
	.byte	0x8
	.byte	0x20
	.byte	0x9f
	.long	0
	.long	0
.LLST10:
	.long	.LVL16
	.long	.LVL17
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.long	0
	.long	0
.LLST11:
	.long	.LVL23
	.long	.LVL24
	.word	0x3
	.byte	0x88
	.sleb128 -64
	.byte	0x9f
	.long	.LVL24
	.long	.LVL25
	.word	0x1
	.byte	0x62
	.long	0
	.long	0
.LLST12:
	.long	.LVL29
	.long	.LVL30
	.word	0x4
	.byte	0xa
	.word	0x2580
	.byte	0x9f
	.long	0
	.long	0
.LLST13:
	.long	.LVL29
	.long	.LVL30
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST14:
	.long	.LVL34
	.long	.LVL37
	.word	0x1
	.byte	0x62
	.long	0
	.long	0
.LLST15:
	.long	.LVL35
	.long	.LVL36
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL36
	.long	.LVL37
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST16:
	.long	.LVL36
	.long	.LVL40
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2127
	.sleb128 0
	.long	.LVL40
	.long	.LVL42
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2222
	.sleb128 0
	.long	.LVL45
	.long	.LVL52
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2384
	.sleb128 0
	.long	.LVL52
	.long	.LVL67
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2580
	.sleb128 0
	.long	.LVL67
	.long	.LFE90
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2809
	.sleb128 0
	.long	0
	.long	0
.LLST17:
	.long	.LVL38
	.long	.LVL41
	.word	0x1
	.byte	0x62
	.long	0
	.long	0
.LLST18:
	.long	.LVL39
	.long	.LVL40
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL40
	.long	.LVL41
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST19:
	.long	.LVL40
	.long	.LVL42
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2222
	.sleb128 0
	.long	.LVL45
	.long	.LVL52
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2384
	.sleb128 0
	.long	.LVL52
	.long	.LVL67
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2580
	.sleb128 0
	.long	.LVL67
	.long	.LFE90
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2809
	.sleb128 0
	.long	0
	.long	0
.LLST20:
	.long	.LVL56
	.long	.LVL59
	.word	0x3
	.byte	0x8c
	.sleb128 -1
	.byte	0x9f
	.long	.LVL59
	.long	.LVL60
	.word	0x1
	.byte	0x6c
	.long	.LVL60
	.long	.LVL64
	.word	0x3
	.byte	0x8c
	.sleb128 -1
	.byte	0x9f
	.long	0
	.long	0
.LLST21:
	.long	.LVL45
	.long	.LVL46
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST22:
	.long	.LVL43
	.long	.LVL46
	.word	0x1
	.byte	0x69
	.long	0
	.long	0
.LLST23:
	.long	.LVL44
	.long	.LVL45
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL45
	.long	.LVL46
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST24:
	.long	.LVL45
	.long	.LVL52
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2384
	.sleb128 0
	.long	.LVL52
	.long	.LVL67
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2580
	.sleb128 0
	.long	.LVL67
	.long	.LFE90
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2809
	.sleb128 0
	.long	0
	.long	0
.LLST25:
	.long	.LVL47
	.long	.LVL48
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.long	0
	.long	0
.LLST26:
	.long	.LVL52
	.long	.LVL53
	.word	0x1
	.byte	0x6c
	.long	0
	.long	0
.LLST27:
	.long	.LVL50
	.long	.LVL53
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST28:
	.long	.LVL51
	.long	.LVL52
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL52
	.long	.LVL53
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST29:
	.long	.LVL52
	.long	.LVL67
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2580
	.sleb128 0
	.long	.LVL67
	.long	.LFE90
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2809
	.sleb128 0
	.long	0
	.long	0
.LLST30:
	.long	.LVL54
	.long	.LVL55
	.word	0x3
	.byte	0x8
	.byte	0x20
	.byte	0x9f
	.long	0
	.long	0
.LLST31:
	.long	.LVL61
	.long	.LVL62
	.word	0x3
	.byte	0x8
	.byte	0x20
	.byte	0x9f
	.long	0
	.long	0
.LLST32:
	.long	.LVL63
	.long	.LVL64
	.word	0x2
	.byte	0x40
	.byte	0x9f
	.long	0
	.long	0
.LLST33:
	.long	.LVL67
	.long	.LVL68
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST34:
	.long	.LVL65
	.long	.LVL68
	.word	0x1
	.byte	0x69
	.long	0
	.long	0
.LLST35:
	.long	.LVL66
	.long	.LVL67
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL67
	.long	.LVL68
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST36:
	.long	.LVL69
	.long	.LVL70
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST37:
	.long	.LVL70
	.long	.LVL71
	.word	0x2
	.byte	0x40
	.byte	0x9f
	.long	0
	.long	0
.LLST38:
	.long	.LFB94
	.long	.LCFI9
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.long	.LCFI9
	.long	.LCFI10
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 3
	.long	.LCFI10
	.long	.LCFI11
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 4
	.long	.LCFI11
	.long	.LFE94
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 5
	.long	0
	.long	0
.LLST39:
	.long	.LVL76
	.long	.LVL78
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.long	.LVL78
	.long	.LVL87
	.word	0x6
	.byte	0x60
	.byte	0x93
	.uleb128 0x1
	.byte	0x61
	.byte	0x93
	.uleb128 0x1
	.long	.LVL87
	.long	.LFE94
	.word	0x6
	.byte	0x6e
	.byte	0x93
	.uleb128 0x1
	.byte	0x6f
	.byte	0x93
	.uleb128 0x1
	.long	0
	.long	0
.LLST40:
	.long	.LVL77
	.long	.LVL79
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	.LVL79
	.long	.LVL80
	.word	0x3
	.byte	0x8
	.byte	0x20
	.byte	0x9f
	.long	.LVL80
	.long	.LVL81
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	.LVL81
	.long	.LVL86
	.word	0x1
	.byte	0x6c
	.long	0
	.long	0
.LLST41:
	.long	.LFB95
	.long	.LCFI12
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.long	.LCFI12
	.long	.LCFI13
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 3
	.long	.LCFI13
	.long	.LCFI14
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 4
	.long	.LCFI14
	.long	.LCFI15
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 5
	.long	.LCFI15
	.long	.LCFI16
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 6
	.long	.LCFI16
	.long	.LCFI17
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 7
	.long	.LCFI17
	.long	.LCFI18
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 8
	.long	.LCFI18
	.long	.LCFI19
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 9
	.long	.LCFI19
	.long	.LCFI20
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 10
	.long	.LCFI20
	.long	.LCFI21
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 11
	.long	.LCFI21
	.long	.LCFI22
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 12
	.long	.LCFI22
	.long	.LCFI23
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 13
	.long	.LCFI23
	.long	.LCFI24
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 14
	.long	.LCFI24
	.long	.LCFI25
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 15
	.long	.LCFI25
	.long	.LFE95
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 16
	.long	0
	.long	0
.LLST42:
	.long	.LVL88
	.long	.LVL89-1
	.word	0x1
	.byte	0x66
	.long	0
	.long	0
.LLST43:
	.long	.LVL90
	.long	.LVL91
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.long	.LVL91
	.long	.LFE96
	.word	0x6
	.byte	0x6e
	.byte	0x93
	.uleb128 0x1
	.byte	0x6f
	.byte	0x93
	.uleb128 0x1
	.long	0
	.long	0
.LLST44:
	.long	.LVL90
	.long	.LVL91
	.word	0x7
	.byte	0x88
	.sleb128 13
	.byte	0x94
	.byte	0x1
	.byte	0x31
	.byte	0x1a
	.byte	0x9f
	.long	.LVL91
	.long	.LFE96
	.word	0x5
	.byte	0x88
	.sleb128 0
	.byte	0x31
	.byte	0x1a
	.byte	0x9f
	.long	0
	.long	0
	.section	.debug_aranges,"",@progbits
	.long	0x64
	.word	0x2
	.long	.Ldebug_info0
	.byte	0x4
	.byte	0
	.word	0
	.word	0
	.long	.LFB76
	.long	.LFE76-.LFB76
	.long	.LFB77
	.long	.LFE77-.LFB77
	.long	.LFB75
	.long	.LFE75-.LFB75
	.long	.LFB91
	.long	.LFE91-.LFB91
	.long	.LFB90
	.long	.LFE90-.LFB90
	.long	.LFB92
	.long	.LFE92-.LFB92
	.long	.LFB93
	.long	.LFE93-.LFB93
	.long	.LFB94
	.long	.LFE94-.LFB94
	.long	.LFB95
	.long	.LFE95-.LFB95
	.long	.LFB96
	.long	.LFE96-.LFB96
	.long	0
	.long	0
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.long	.LFB76
	.long	.LFE76
	.long	.LFB77
	.long	.LFE77
	.long	.LFB75
	.long	.LFE75
	.long	.LFB91
	.long	.LFE91
	.long	.LFB90
	.long	.LFE90
	.long	.LFB92
	.long	.LFE92
	.long	.LFB93
	.long	.LFE93
	.long	.LFB94
	.long	.LFE94
	.long	.LFB95
	.long	.LFE95
	.long	.LFB96
	.long	.LFE96
	.long	0
	.long	0
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF72:
	.string	"wdt_disable"
.LASF100:
	.string	"VirtualSerial_CDC_Interface"
.LASF114:
	.string	"LEDs_Init"
.LASF111:
	.string	"__iCliRetVal"
.LASF94:
	.string	"__vector_23"
.LASF66:
	.string	"sequence_len"
.LASF10:
	.string	"long long unsigned int"
.LASF78:
	.string	"RingBuffer_IsEmpty"
.LASF12:
	.string	"DEVICE_STATE_Unattached"
.LASF14:
	.string	"DEVICE_STATE_Default"
.LASF3:
	.string	"int16_t"
.LASF9:
	.string	"long long int"
.LASF0:
	.string	"signed char"
.LASF43:
	.string	"BaudRateBPS"
.LASF102:
	.string	"CDC_Device_ReceiveByte"
.LASF80:
	.string	"BaudRate"
.LASF24:
	.string	"CDC_PARITY_None"
.LASF79:
	.string	"Serial_Init"
.LASF69:
	.string	"replacement_len"
.LASF6:
	.string	"long int"
.LASF58:
	.string	"RxLEDPulse"
.LASF57:
	.string	"TxLEDPulse"
.LASF44:
	.string	"CharFormat"
.LASF71:
	.string	"replacement_index"
.LASF36:
	.string	"DataOUTEndpointDoubleBank"
.LASF4:
	.string	"uint16_t"
.LASF18:
	.string	"USB_Device_States_t"
.LASF31:
	.string	"DataINEndpointNumber"
.LASF84:
	.string	"LEDMask"
.LASF108:
	.string	"GNU C99 5.4.0 -mn-flash=1 -mno-skip-bug -mmcu=avr35 -gdwarf-2 -Os -std=gnu99 -funsigned-char -funsigned-bitfields -ffunction-sections -fno-inline-small-functions -fpack-struct -fshort-enums -fno-strict-aliasing"
.LASF42:
	.string	"DeviceToHost"
.LASF61:
	.string	"__ToDo"
.LASF55:
	.string	"withheld_bytes"
.LASF5:
	.string	"unsigned int"
.LASF98:
	.string	"USARTtoUSB_Buffer"
.LASF103:
	.string	"CDC_Device_SendByte"
.LASF96:
	.string	"CurrentDTRState"
.LASF28:
	.string	"CDC_PARITY_Space"
.LASF8:
	.string	"long unsigned int"
.LASF19:
	.string	"CDC_LineEncodingFormats_t"
.LASF27:
	.string	"CDC_PARITY_Mark"
.LASF60:
	.string	"sreg_save"
.LASF20:
	.string	"CDC_LINEENCODING_OneStopBit"
.LASF73:
	.string	"temp_reg"
.LASF83:
	.string	"LEDs_TurnOnLEDs"
.LASF16:
	.string	"DEVICE_STATE_Configured"
.LASF23:
	.string	"CDC_LineEncodingParity_t"
.LASF49:
	.string	"Config"
.LASF113:
	.string	"RingBuffer_Remove"
.LASF63:
	.string	"RingBuffer_Insert"
.LASF35:
	.string	"DataOUTEndpointSize"
.LASF17:
	.string	"DEVICE_STATE_Suspended"
.LASF30:
	.string	"ControlInterfaceNumber"
.LASF25:
	.string	"CDC_PARITY_Odd"
.LASF77:
	.string	"RingBuffer_IsFull"
.LASF32:
	.string	"DataINEndpointSize"
.LASF107:
	.string	"CDC_Device_ProcessControlRequest"
.LASF11:
	.string	"sizetype"
.LASF34:
	.string	"DataOUTEndpointNumber"
.LASF53:
	.string	"Count"
.LASF22:
	.string	"CDC_LINEENCODING_TwoStopBits"
.LASF67:
	.string	"target_offset_start"
.LASF54:
	.string	"is_blocking"
.LASF37:
	.string	"NotificationEndpointNumber"
.LASF70:
	.string	"current_data_offset"
.LASF15:
	.string	"DEVICE_STATE_Addressed"
.LASF13:
	.string	"DEVICE_STATE_Powered"
.LASF33:
	.string	"DataINEndpointDoubleBank"
.LASF87:
	.string	"ReceivedByte"
.LASF93:
	.string	"ConfigMask"
.LASF88:
	.string	"SetupHardware"
.LASF56:
	.string	"RingBuff_t"
.LASF104:
	.string	"CDC_Device_USBTask"
.LASF86:
	.string	"BufferCount"
.LASF40:
	.string	"_Bool"
.LASF1:
	.string	"unsigned char"
.LASF90:
	.string	"EVENT_USB_Device_UnhandledControlRequest"
.LASF81:
	.string	"DoubleSpeed"
.LASF68:
	.string	"replacement_bytes"
.LASF38:
	.string	"NotificationEndpointSize"
.LASF76:
	.string	"RingBuffer_GetCount"
.LASF85:
	.string	"LEDs_TurnOffLEDs"
.LASF7:
	.string	"uint32_t"
.LASF26:
	.string	"CDC_PARITY_Even"
.LASF105:
	.string	"USB_USBTask"
.LASF101:
	.string	"USB_Init"
.LASF29:
	.string	"char"
.LASF106:
	.string	"CDC_Device_ConfigureEndpoints"
.LASF50:
	.string	"State"
.LASF65:
	.string	"sequence"
.LASF97:
	.string	"USBtoUSART_Buffer"
.LASF21:
	.string	"CDC_LINEENCODING_OneAndAHalfStopBits"
.LASF95:
	.string	"EVENT_CDC_Device_ControLineStateChanged"
.LASF59:
	.string	"PingPongLEDPulse"
.LASF47:
	.string	"ControlLineStates"
.LASF99:
	.string	"PulseMSRemaining"
.LASF62:
	.string	"__iRestore"
.LASF82:
	.string	"RingBuffer_InitBuffer"
.LASF110:
	.string	"/mnt/c/Users/Salaar Masood/OneDrive - Higher Education Commission/CS677 (IoT)/Research_Project/ArduinoCore-avr/firmwares/atmegaxxu2/arduino-usbserial"
.LASF109:
	.string	"Arduino-usbserial.c"
.LASF48:
	.string	"LineEncoding"
.LASF52:
	.string	"Buffer"
.LASF46:
	.string	"DataBits"
.LASF2:
	.string	"uint8_t"
.LASF64:
	.string	"Data"
.LASF39:
	.string	"NotificationEndpointDoubleBank"
.LASF89:
	.string	"EVENT_USB_Device_ConfigurationChanged"
.LASF92:
	.string	"CDCInterfaceInfo"
.LASF45:
	.string	"ParityType"
.LASF91:
	.string	"EVENT_CDC_Device_LineEncodingChanged"
.LASF75:
	.string	"DataByte"
.LASF115:
	.string	"main"
.LASF112:
	.string	"RingBuffer_Insert_Unmodified"
.LASF74:
	.string	"Serial_TxByte"
.LASF51:
	.string	"USB_ClassInfo_CDC_Device_t"
.LASF41:
	.string	"HostToDevice"
	.ident	"GCC: (GNU) 5.4.0"
.global __do_copy_data
.global __do_clear_bss
