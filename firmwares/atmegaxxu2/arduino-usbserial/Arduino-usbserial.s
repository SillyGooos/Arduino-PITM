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
	.loc 1 941 0
	.cfi_startproc
.LVL0:
/* prologue: function */
/* frame size = 0 */
/* stack size = 0 */
.L__stack_usage = 0
	.loc 1 942 0
	movw r30,r24
	subi r30,-128
	sbci r31,-1
	ld r26,Z
	ldd r27,Z+1
	st X,r22
	.loc 1 943 0
	ld r26,Z
	ldd r27,Z+1
	movw r18,r26
	subi r18,-1
	sbci r19,-1
	cp r18,r30
	cpc r19,r31
	breq .L2
	std Z+1,r19
	st Z,r18
.L3:
.LBB64:
	.loc 1 945 0
	in r18,__SREG__
.LVL1:
.LBB65:
.LBB66:
	.file 2 "/usr/lib/avr/include/util/atomic.h"
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL2:
/* #NOAPP */
.LBE66:
.LBE65:
	.loc 1 945 0
	movw r30,r24
	subi r30,124
	sbci r31,-1
	ld r24,Z
.LVL3:
	subi r24,lo8(-(1))
	st Z,r24
.LVL4:
.LBB67:
.LBB68:
	.loc 2 70 0
	out __SREG__,r18
	.loc 2 71 0
.LVL5:
/* epilogue start */
.LBE68:
.LBE67:
.LBE64:
	.loc 1 946 0
	ret
.LVL6:
.L2:
	.loc 1 944 0
	adiw r26,1+1
	st X,r25
	st -X,r24
	sbiw r26,1
	rjmp .L3
	.cfi_endproc
.LFE76:
	.size	RingBuffer_Insert_Unmodified, .-RingBuffer_Insert_Unmodified
	.section	.text.HandleHostToTarget.constprop.5,"ax",@progbits
	.type	HandleHostToTarget.constprop.5, @function
HandleHostToTarget.constprop.5:
.LFB107:
	.loc 1 984 0
	.cfi_startproc
.LVL7:
	push r16
.LCFI0:
	.cfi_def_cfa_offset 3
	.cfi_offset 16, -2
	push r17
.LCFI1:
	.cfi_def_cfa_offset 4
	.cfi_offset 17, -3
	push r28
.LCFI2:
	.cfi_def_cfa_offset 5
	.cfi_offset 28, -4
	push r29
.LCFI3:
	.cfi_def_cfa_offset 6
	.cfi_offset 29, -5
/* prologue: function */
/* frame size = 0 */
/* stack size = 4 */
.L__stack_usage = 4
.LVL8:
	.loc 1 985 0
	lds r30,hostState
	cpi r30,lo8(12)
	brlo .+2
	rjmp .L4
	mov r22,r24
	ldi r31,0
	subi r30,lo8(-(gs(.L7)))
	sbci r31,hi8(-(gs(.L7)))
	jmp __tablejump2__
	.p2align	1
.L7:
	.word gs(.L6)
	.word gs(.L8)
	.word gs(.L9)
	.word gs(.L10)
	.word gs(.L11)
	.word gs(.L12)
	.word gs(.L13)
	.word gs(.L14)
	.word gs(.L15)
	.word gs(.L16)
	.word gs(.L17)
	.word gs(.L18)
.L6:
	.loc 1 988 0
	ldi r24,lo8(1)
.LVL9:
	.loc 1 987 0
	cpi r22,lo8(85)
	breq .L35
	.loc 1 991 0
	ldi r24,lo8(4)
	.loc 1 990 0
	cpi r22,lo8(100)
	breq .L35
	.loc 1 993 0
	cpi r22,lo8(116)
	brne .L36
	.loc 1 995 0
	ldi r24,lo8(1)
	sts heldCount,r24
	sts heldBytes,r22
	.loc 1 996 0
	ldi r24,lo8(8)
.L34:
	.loc 1 1085 0
	sts hostState,r24
	rjmp .L4
.L8:
	.loc 1 1003 0
	ldi r25,0
	sts PendingReadAddr+1,r25
	sts PendingReadAddr,r24
	.loc 1 1004 0
	ldi r24,lo8(2)
.L35:
	.loc 1 1035 0
	sts hostState,r24
	rjmp .L36
.L9:
	.loc 1 1009 0
	lds r24,PendingReadAddr
	lds r25,PendingReadAddr+1
	or r25,r22
	sts PendingReadAddr+1,r25
	sts PendingReadAddr,r24
	.loc 1 1010 0
	ldi r24,lo8(3)
	rjmp .L35
.L10:
	.loc 1 1015 0
	sts hostState,__zero_reg__
.L36:
	.loc 1 1036 0
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
/* epilogue start */
	.loc 1 1107 0
	pop r29
	pop r28
	pop r17
	pop r16
	.loc 1 1036 0
	jmp RingBuffer_Insert_Unmodified
.LVL10:
.L11:
	.loc 1 1020 0
	sts PendingProgLen,__zero_reg__
	sts PendingProgLen+1,r24
	.loc 1 1021 0
	ldi r24,lo8(5)
	rjmp .L35
.L12:
	.loc 1 1026 0
	lds r24,PendingProgLen
	lds r25,PendingProgLen+1
	or r24,r22
	sts PendingProgLen+1,r25
	sts PendingProgLen,r24
	.loc 1 1027 0
	ldi r24,lo8(6)
	rjmp .L35
.L13:
	.loc 1 1032 0
	sts PendingProgMemtype,r24
	.loc 1 1033 0
	sts ProgBytesSeen+1,__zero_reg__
	sts ProgBytesSeen,__zero_reg__
	.loc 1 1034 0
	sts heldCount,__zero_reg__
	.loc 1 1035 0
	ldi r24,lo8(7)
	rjmp .L35
.L14:
	.loc 1 1040 0
	lds r24,PendingReadAddr
	lds r25,PendingReadAddr+1
	or r24,r25
	breq .+2
	rjmp .L22
	lds r24,PendingProgMemtype
	cpi r24,lo8(70)
	breq .+2
	rjmp .L22
	lds r24,ProgBytesSeen
	lds r25,ProgBytesSeen+1
	sbiw r24,4
	brlo .+2
	rjmp .L22
	.loc 1 1041 0
	lds r30,heldCount
	ldi r24,lo8(1)
	add r24,r30
	sts heldCount,r24
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	st Z,r22
	.loc 1 1042 0
	cpi r24,lo8(4)
	brne .L23
	.loc 1 1043 0
	lds r24,heldBytes
	sts ReadPatchTable,r24
	.loc 1 1044 0
	lds r25,heldBytes+1
	sts ReadPatchTable+1,r25
	.loc 1 1045 0
	lds r18,heldBytes+2
	sts ReadPatchTable+2,r18
	.loc 1 1046 0
	lds r18,heldBytes+3
	sts ReadPatchTable+3,r18
	.loc 1 1048 0
	andi r25,lo8(-2)
	cpi r25,lo8(-108)
	brne .L24
	andi r24,lo8(14)
	cpi r24,lo8(12)
	brne .L24
	.loc 1 1049 0
	ldi r22,lo8(12)
.LVL11:
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL12:
	.loc 1 1050 0
	ldi r22,lo8(-108)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL13:
	.loc 1 1051 0
	ldi r22,lo8(-64)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL14:
	.loc 1 1052 0
	ldi r22,lo8(62)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL15:
.L25:
	.loc 1 1058 0
	sts heldCount,__zero_reg__
.L23:
	.loc 1 1064 0
	lds r24,ProgBytesSeen
	lds r25,ProgBytesSeen+1
	adiw r24,1
	sts ProgBytesSeen+1,r25
	sts ProgBytesSeen,r24
	.loc 1 1065 0
	lds r18,PendingProgLen
	lds r19,PendingProgLen+1
	cp r24,r18
	cpc r25,r19
	brne .L4
.L27:
	.loc 1 1066 0
	sts hostState,__zero_reg__
.L4:
/* epilogue start */
	.loc 1 1107 0
	pop r29
	pop r28
	pop r17
	pop r16
	ret
.LVL16:
.L24:
	ldi r28,lo8(heldBytes)
	ldi r29,hi8(heldBytes)
.LVL17:
.L26:
.LBB78:
	.loc 1 1055 0
	ld r22,Y+
.LVL18:
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL19:
	.loc 1 1054 0
	ldi r24,hi8(heldBytes+4)
	cpi r28,lo8(heldBytes+4)
	cpc r29,r24
	brne .L26
	rjmp .L25
.LVL20:
.L22:
.LBE78:
	.loc 1 1061 0
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL21:
	rjmp .L23
.LVL22:
.L15:
	.loc 1 1071 0
	lds r30,heldCount
	ldi r24,lo8(1)
	add r24,r30
	sts heldCount,r24
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	st Z,r22
	.loc 1 1072 0
	sts PendingReadLen,__zero_reg__
	sts PendingReadLen+1,r22
	.loc 1 1073 0
	ldi r24,lo8(9)
	rjmp .L34
.L16:
	.loc 1 1077 0
	lds r30,heldCount
	ldi r24,lo8(1)
	add r24,r30
	sts heldCount,r24
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	st Z,r22
	.loc 1 1078 0
	lds r24,PendingReadLen
	lds r25,PendingReadLen+1
	or r24,r22
	sts PendingReadLen+1,r25
	sts PendingReadLen,r24
	.loc 1 1079 0
	ldi r24,lo8(10)
	rjmp .L34
.L17:
	.loc 1 1083 0
	lds r30,heldCount
	ldi r24,lo8(1)
	add r24,r30
	sts heldCount,r24
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	st Z,r22
	.loc 1 1084 0
	sts PendingReadMemtype,r22
	.loc 1 1085 0
	ldi r24,lo8(11)
	rjmp .L34
.L18:
	.loc 1 1089 0
	lds r30,heldCount
	ldi r29,lo8(1)
	add r29,r30
	sts heldCount,r29
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	st Z,r24
	.loc 1 1090 0
	cpi r24,lo8(32)
	breq .+2
	rjmp .L27
	.loc 1 1091 0
	lds r24,AlreadyInjected
	cpse r24,__zero_reg__
	rjmp .L28
	.loc 1 1092 0
	ldi r24,lo8(1)
	sts AlreadyInjected,r24
	.loc 1 1093 0
	sts InjectionStep,r24
.LVL23:
.LBB79:
.LBB80:
	.loc 1 963 0
	ldi r22,lo8(85)
.LVL24:
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL25:
	.loc 1 964 0
	ldi r22,lo8(-64)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL26:
	.loc 1 965 0
	ldi r22,lo8(62)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL27:
	.loc 1 966 0
	ldi r22,lo8(32)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL28:
	.loc 1 969 0
	ldi r22,lo8(100)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL29:
	.loc 1 970 0
	ldi r22,0
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL30:
	.loc 1 971 0
	ldi r22,lo8(36)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL31:
	.loc 1 972 0
	ldi r22,lo8(70)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL32:
	ldi r28,lo8(injectData)
	ldi r29,hi8(injectData)
	ldi r16,lo8(injectData+36)
	ldi r17,hi8(injectData+36)
.LVL33:
.L29:
	.loc 1 975 0
	ld r22,Y+
.LVL34:
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL35:
	.loc 1 974 0
	cp r16,r28
	cpc r17,r29
	brne .L29
	.loc 1 977 0
	ldi r22,lo8(32)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL36:
.LBB81:
	.loc 1 979 0
	in r24,__SREG__
.LVL37:
.LBB82:
.LBB83:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL38:
/* #NOAPP */
.LBE83:
.LBE82:
	.loc 1 980 0
	ldi r25,lo8(2)
	sts ResponsesToSwallow,r25
.LVL39:
.LBB84:
.LBB85:
	.loc 2 70 0
	out __SREG__,r24
	.loc 2 71 0
.LVL40:
	rjmp .L27
.LVL41:
.L28:
.LBE85:
.LBE84:
.LBE81:
.LBE80:
.LBE79:
	.loc 1 1097 0
	ldi r24,lo8(1)
	sts RealReadResponsePending,r24
.LVL42:
	ldi r16,lo8(heldBytes)
	ldi r17,hi8(heldBytes)
.LBB86:
	.loc 1 1098 0
	ldi r28,0
.LVL43:
.L30:
	cp r28,r29
	brlo .L31
.LBE86:
	.loc 1 1101 0
	sts heldCount,__zero_reg__
	rjmp .L27
.L31:
.LBB87:
	.loc 1 1099 0
	movw r30,r16
	ld r22,Z+
	movw r16,r30
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL44:
	.loc 1 1098 0
	subi r28,lo8(-(1))
.LVL45:
	rjmp .L30
.LBE87:
	.cfi_endproc
.LFE107:
	.size	HandleHostToTarget.constprop.5, .-HandleHostToTarget.constprop.5
	.section	.text.SetupHardware,"ax",@progbits
.global	SetupHardware
	.type	SetupHardware, @function
SetupHardware:
.LFB96:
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
.LBB94:
.LBB95:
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
.LVL46:
/* #NOAPP */
.LBE95:
.LBE94:
.LBB96:
.LBB97:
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
.LVL47:
.LBE97:
.LBE96:
.LBB98:
.LBB99:
	.file 6 "./Board/LEDs.h"
	.loc 6 69 0
	in r24,0xa
	ori r24,lo8(48)
	out 0xa,r24
	.loc 6 70 0
	in r24,0xb
	ori r24,lo8(48)
	out 0xb,r24
.LBE99:
.LBE98:
	.loc 3 150 0
	call USB_Init
.LVL48:
	.loc 3 153 0
	ldi r24,lo8(4)
	out 0x25,r24
	.loc 3 156 0
	sbi 0xb,7
	.loc 3 157 0
	sbi 0xa,7
/* epilogue start */
	.loc 3 158 0
	ret
	.cfi_endproc
.LFE96:
	.size	SetupHardware, .-SetupHardware
	.section	.text.startup.main,"ax",@progbits
.global	main
	.type	main, @function
main:
.LFB95:
	.loc 3 81 0
	.cfi_startproc
/* prologue: function */
/* frame size = 0 */
/* stack size = 0 */
.L__stack_usage = 0
	.loc 3 82 0
	call SetupHardware
.LVL49:
	.loc 3 84 0
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	sts USBtoUSART_Buffer+133,__zero_reg__
.LVL50:
.LBB167:
.LBB168:
	.loc 1 844 0
	in r18,__SREG__
.LVL51:
.LBB169:
.LBB170:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL52:
/* #NOAPP */
.LBE170:
.LBE169:
	.loc 1 846 0
	sts USBtoUSART_Buffer+128+1,r25
	sts USBtoUSART_Buffer+128,r24
	.loc 1 847 0
	sts USBtoUSART_Buffer+130+1,r25
	sts USBtoUSART_Buffer+130,r24
.LVL53:
.LBB171:
.LBB172:
	.loc 2 70 0
	out __SREG__,r18
	.loc 2 71 0
.LVL54:
.LBE172:
.LBE171:
.LBE168:
.LBE167:
.LBB173:
.LBB174:
	.loc 1 844 0
	in r18,__SREG__
.LVL55:
.LBB175:
.LBB176:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL56:
/* #NOAPP */
.LBE176:
.LBE175:
	.loc 1 846 0
	ldi r24,lo8(USARTtoUSB_Buffer)
	ldi r25,hi8(USARTtoUSB_Buffer)
	sts USARTtoUSB_Buffer+128+1,r25
	sts USARTtoUSB_Buffer+128,r24
	.loc 1 847 0
	sts USARTtoUSB_Buffer+130+1,r25
	sts USARTtoUSB_Buffer+130,r24
.LVL57:
.LBB177:
.LBB178:
	.loc 2 70 0
	out __SREG__,r18
	.loc 2 71 0
.LVL58:
.LBE178:
.LBE177:
.LBE174:
.LBE173:
	.loc 3 89 0
/* #APP */
 ;  89 "Arduino-usbserial.c" 1
	sei
 ;  0 "" 2
/* #NOAPP */
.LBB179:
.LBB180:
.LBB181:
	.loc 1 950 0
	movw r16,r24
.LBE181:
.LBE180:
	.loc 3 111 0
	ldi r24,lo8(3)
	mov r14,r24
.LBB189:
.LBB190:
.LBB191:
.LBB192:
	.loc 1 933 0
	ldi r28,lo8(USBtoUSART_Buffer)
	ldi r29,hi8(USBtoUSART_Buffer)
.LVL59:
.L57:
.LBE192:
.LBE191:
.LBE190:
.LBE189:
.LBB200:
.LBB201:
.LBB202:
.LBB203:
	in r25,__SREG__
.LVL60:
.LBB204:
.LBB205:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL61:
/* #NOAPP */
.LBE205:
.LBE204:
	.loc 1 933 0
	lds r24,USBtoUSART_Buffer+132
.LVL62:
.LBB206:
.LBB207:
	.loc 2 70 0
	out __SREG__,r25
	.loc 2 71 0
.LVL63:
.LBE207:
.LBE206:
.LBE203:
.LBE202:
.LBE201:
.LBE200:
	.loc 3 94 0
	cpi r24,lo8(-128)
	breq .L40
.LBB208:
	.loc 3 96 0
	ldi r24,lo8(VirtualSerial_CDC_Interface)
	ldi r25,hi8(VirtualSerial_CDC_Interface)
	call CDC_Device_ReceiveByte
.LVL64:
	.loc 3 99 0
	sbrs r25,7
.LVL65:
.LBB209:
.LBB210:
	.loc 1 1215 0
	call HandleHostToTarget.constprop.5
.LVL66:
.L40:
.LBE210:
.LBE209:
.LBE208:
.LBB211:
.LBB212:
.LBB213:
	.loc 1 933 0
	in r24,__SREG__
.LVL67:
.LBB214:
.LBB215:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL68:
/* #NOAPP */
.LBE215:
.LBE214:
	.loc 1 933 0
	lds r15,USARTtoUSB_Buffer+132
.LVL69:
.LBB216:
.LBB217:
	.loc 2 70 0
	out __SREG__,r24
	.loc 2 71 0
.LVL70:
.LBE217:
.LBE216:
.LBE213:
.LBE212:
.LBE211:
	.loc 3 105 0
	sbic 0x15,0
	rjmp .L42
	.loc 3 105 0 is_stmt 0 discriminator 1
	ldi r24,lo8(96)
	cp r24,r15
	brsh .L43
.L42:
	.loc 3 107 0 is_stmt 1
	sbi 0x15,0
	.loc 3 109 0
	lds r24,USARTtoUSB_Buffer+132
	tst r24
	breq .L45
.LVL71:
.LBB218:
.LBB219:
	.loc 6 75 0
	cbi 0xb,5
.LVL72:
.LBE219:
.LBE218:
	.loc 3 111 0
	sts PulseMSRemaining,r14
.LVL73:
.L45:
	.loc 3 115 0
	dec r15
.LVL74:
	ldi r24,lo8(-1)
	cpse r15,r24
	rjmp .L48
	.loc 3 119 0
	lds r24,PulseMSRemaining
	tst r24
	breq .L50
	.loc 3 119 0 is_stmt 0 discriminator 1
	lds r24,PulseMSRemaining
	subi r24,lo8(-(-1))
	sts PulseMSRemaining,r24
	cpse r24,__zero_reg__
	rjmp .L50
.LVL75:
.LBB220:
.LBB221:
	.loc 6 80 0 is_stmt 1
	sbi 0xb,5
.LVL76:
.L50:
.LBE221:
.LBE220:
	.loc 3 123 0
	lds r24,PulseMSRemaining+1
	tst r24
	breq .L43
	.loc 3 123 0 is_stmt 0 discriminator 1
	lds r24,PulseMSRemaining+1
	subi r24,lo8(-(-1))
	sts PulseMSRemaining+1,r24
	cpse r24,__zero_reg__
	rjmp .L43
.LVL77:
.LBB222:
.LBB223:
	.loc 6 80 0 is_stmt 1
	sbi 0xb,4
.LVL78:
.L43:
.LBE223:
.LBE222:
.LBB224:
.LBB199:
.LBB198:
.LBB197:
	.loc 1 933 0
	in r25,__SREG__
.LVL79:
.LBB193:
.LBB194:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL80:
/* #NOAPP */
.LBE194:
.LBE193:
	.loc 1 933 0
	lds r24,USBtoUSART_Buffer+132
.LVL81:
.LBB195:
.LBB196:
	.loc 2 70 0
	out __SREG__,r25
	.loc 2 71 0
.LVL82:
.LBE196:
.LBE195:
.LBE197:
.LBE198:
.LBE199:
.LBE224:
	.loc 3 128 0
	tst r24
	breq .L53
.LVL83:
.LBB225:
.LBB226:
	.loc 1 950 0
	lds r30,USBtoUSART_Buffer+130
	lds r31,USBtoUSART_Buffer+130+1
	ld r25,Z+
.LVL84:
	.loc 1 951 0
	ldi r24,hi8(USBtoUSART_Buffer+128)
	cpi r30,lo8(USBtoUSART_Buffer+128)
	cpc r31,r24
	breq .L54
	sts USBtoUSART_Buffer+130+1,r31
	sts USBtoUSART_Buffer+130,r30
.L55:
.LBB227:
	.loc 1 953 0
	in r18,__SREG__
.LVL85:
.LBB228:
.LBB229:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL86:
/* #NOAPP */
.LBE229:
.LBE228:
	.loc 1 953 0
	lds r24,USBtoUSART_Buffer+132
	subi r24,lo8(-(-1))
	sts USBtoUSART_Buffer+132,r24
.LVL87:
.LBB230:
.LBB231:
	.loc 2 70 0
	out __SREG__,r18
	.loc 2 71 0
.LVL88:
.L56:
.LBE231:
.LBE230:
.LBE227:
.LBE226:
.LBE225:
.LBB233:
.LBB234:
	.loc 5 142 0
	lds r24,200
	sbrs r24,5
	rjmp .L56
	.loc 5 143 0
	sts 206,r25
.LVL89:
.LBE234:
.LBE233:
.LBB235:
.LBB236:
	.loc 6 75 0
	cbi 0xb,4
.LVL90:
.LBE236:
.LBE235:
	.loc 3 132 0
	sts PulseMSRemaining+1,r14
.LVL91:
.L53:
	.loc 3 135 0
	ldi r24,lo8(VirtualSerial_CDC_Interface)
	ldi r25,hi8(VirtualSerial_CDC_Interface)
	call CDC_Device_USBTask
.LVL92:
	.loc 3 136 0
	call USB_USBTask
.LVL93:
.LBE179:
	.loc 3 92 0
	rjmp .L57
.LVL94:
.L48:
.LBB240:
.LBB237:
.LBB187:
	.loc 1 950 0
	lds r30,USARTtoUSB_Buffer+130
	lds r31,USARTtoUSB_Buffer+130+1
	ld r22,Z+
.LVL95:
	.loc 1 951 0
	ldi r24,hi8(USARTtoUSB_Buffer+128)
	cpi r30,lo8(USARTtoUSB_Buffer+128)
	cpc r31,r24
	breq .L46
	sts USARTtoUSB_Buffer+130+1,r31
	sts USARTtoUSB_Buffer+130,r30
.L47:
.LBB182:
	.loc 1 953 0
	in r25,__SREG__
.LVL96:
.LBB183:
.LBB184:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL97:
/* #NOAPP */
.LBE184:
.LBE183:
	.loc 1 953 0
	lds r24,USARTtoUSB_Buffer+132
	subi r24,lo8(-(-1))
	sts USARTtoUSB_Buffer+132,r24
.LVL98:
.LBB185:
.LBB186:
	.loc 2 70 0
	out __SREG__,r25
	.loc 2 71 0
.LVL99:
.LBE186:
.LBE185:
.LBE182:
.LBE187:
.LBE237:
	.loc 3 116 0
	ldi r24,lo8(VirtualSerial_CDC_Interface)
	ldi r25,hi8(VirtualSerial_CDC_Interface)
	call CDC_Device_SendByte
.LVL100:
	rjmp .L45
.LVL101:
.L46:
.LBB238:
.LBB188:
	.loc 1 952 0
	sts USARTtoUSB_Buffer+130+1,r17
	sts USARTtoUSB_Buffer+130,r16
	rjmp .L47
.LVL102:
.L54:
.LBE188:
.LBE238:
.LBB239:
.LBB232:
	sts USBtoUSART_Buffer+130+1,r29
	sts USBtoUSART_Buffer+130,r28
	rjmp .L55
.LBE232:
.LBE239:
.LBE240:
	.cfi_endproc
.LFE95:
	.size	main, .-main
	.section	.text.EVENT_USB_Device_ConfigurationChanged,"ax",@progbits
.global	EVENT_USB_Device_ConfigurationChanged
	.type	EVENT_USB_Device_ConfigurationChanged, @function
EVENT_USB_Device_ConfigurationChanged:
.LFB97:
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
.LVL103:
	.cfi_endproc
.LFE97:
	.size	EVENT_USB_Device_ConfigurationChanged, .-EVENT_USB_Device_ConfigurationChanged
	.section	.text.EVENT_USB_Device_UnhandledControlRequest,"ax",@progbits
.global	EVENT_USB_Device_UnhandledControlRequest
	.type	EVENT_USB_Device_UnhandledControlRequest, @function
EVENT_USB_Device_UnhandledControlRequest:
.LFB98:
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
.LVL104:
	.cfi_endproc
.LFE98:
	.size	EVENT_USB_Device_UnhandledControlRequest, .-EVENT_USB_Device_UnhandledControlRequest
	.section	.text.EVENT_CDC_Device_LineEncodingChanged,"ax",@progbits
.global	EVENT_CDC_Device_LineEncodingChanged
	.type	EVENT_CDC_Device_LineEncodingChanged, @function
EVENT_CDC_Device_LineEncodingChanged:
.LFB99:
	.loc 3 177 0
	.cfi_startproc
.LVL105:
	push r16
.LCFI4:
	.cfi_def_cfa_offset 3
	.cfi_offset 16, -2
	push r17
.LCFI5:
	.cfi_def_cfa_offset 4
	.cfi_offset 17, -3
	push r28
.LCFI6:
	.cfi_def_cfa_offset 5
	.cfi_offset 28, -4
/* prologue: function */
/* frame size = 0 */
/* stack size = 3 */
.L__stack_usage = 3
	movw r16,r24
.LVL106:
	.loc 3 180 0
	movw r30,r24
	ldd r24,Z+20
.LVL107:
	.loc 3 183 0
	ldi r28,lo8(48)
	.loc 3 180 0
	cpi r24,lo8(1)
	breq .L72
	.loc 3 186 0
	ldi r28,lo8(32)
	.loc 3 180 0
	cpi r24,lo8(2)
	breq .L72
	.loc 3 178 0
	ldi r28,0
.L72:
.LVL108:
	.loc 3 190 0
	movw r30,r16
	ldd r24,Z+19
	cpi r24,lo8(2)
	brne .L75
	.loc 3 191 0
	ori r28,lo8(8)
.LVL109:
.L75:
	.loc 3 193 0
	movw r30,r16
	ldd r24,Z+21
	cpi r24,lo8(7)
	breq .L77
	cpi r24,lo8(8)
	breq .L78
	cpi r24,lo8(6)
	brne .L76
	.loc 3 196 0
	ori r28,lo8(2)
.LVL110:
.L76:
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
	breq .L83
	.loc 3 214 0 discriminator 2
	movw r24,r20
	movw r22,r18
	lsr r25
	ror r24
	ror r23
	ror r22
	subi r22,-128
	sbci r23,123
	sbci r24,-31
	sbci r25,-1
	call __udivmodsi4
	.loc 3 212 0 discriminator 2
	subi r18,1
	sbc r19,__zero_reg__
.L80:
	.loc 3 212 0 is_stmt 0 discriminator 4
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
	breq .L84
	.loc 3 217 0 is_stmt 0
	ldi r24,lo8(2)
.L81:
	.loc 3 217 0 discriminator 4
	sts 200,r24
	.loc 3 218 0 is_stmt 1 discriminator 4
	ldi r24,lo8(-104)
	sts 201,r24
/* epilogue start */
	.loc 3 219 0 discriminator 4
	pop r28
.LVL111:
	pop r17
	pop r16
.LVL112:
	ret
.LVL113:
.L77:
	.loc 3 199 0
	ori r28,lo8(4)
.LVL114:
	.loc 3 200 0
	rjmp .L76
.L78:
	.loc 3 202 0
	ori r28,lo8(6)
.LVL115:
	.loc 3 203 0
	rjmp .L76
.L83:
	.loc 3 212 0
	ldi r18,lo8(16)
	ldi r19,0
	rjmp .L80
.L84:
	.loc 3 217 0
	ldi r24,0
	rjmp .L81
	.cfi_endproc
.LFE99:
	.size	EVENT_CDC_Device_LineEncodingChanged, .-EVENT_CDC_Device_LineEncodingChanged
	.section	.text.__vector_23,"ax",@progbits
.global	__vector_23
	.type	__vector_23, @function
__vector_23:
.LFB100:
	.loc 3 225 0
	.cfi_startproc
	push r1
.LCFI7:
	.cfi_def_cfa_offset 3
	.cfi_offset 1, -2
	push r0
.LCFI8:
	.cfi_def_cfa_offset 4
	.cfi_offset 0, -3
	in r0,__SREG__
	push r0
	clr __zero_reg__
	push r16
.LCFI9:
	.cfi_def_cfa_offset 5
	.cfi_offset 16, -4
	push r17
.LCFI10:
	.cfi_def_cfa_offset 6
	.cfi_offset 17, -5
	push r18
.LCFI11:
	.cfi_def_cfa_offset 7
	.cfi_offset 18, -6
	push r19
.LCFI12:
	.cfi_def_cfa_offset 8
	.cfi_offset 19, -7
	push r20
.LCFI13:
	.cfi_def_cfa_offset 9
	.cfi_offset 20, -8
	push r21
.LCFI14:
	.cfi_def_cfa_offset 10
	.cfi_offset 21, -9
	push r22
.LCFI15:
	.cfi_def_cfa_offset 11
	.cfi_offset 22, -10
	push r23
.LCFI16:
	.cfi_def_cfa_offset 12
	.cfi_offset 23, -11
	push r24
.LCFI17:
	.cfi_def_cfa_offset 13
	.cfi_offset 24, -12
	push r25
.LCFI18:
	.cfi_def_cfa_offset 14
	.cfi_offset 25, -13
	push r26
.LCFI19:
	.cfi_def_cfa_offset 15
	.cfi_offset 26, -14
	push r27
.LCFI20:
	.cfi_def_cfa_offset 16
	.cfi_offset 27, -15
	push r28
.LCFI21:
	.cfi_def_cfa_offset 17
	.cfi_offset 28, -16
	push r29
.LCFI22:
	.cfi_def_cfa_offset 18
	.cfi_offset 29, -17
	push r30
.LCFI23:
	.cfi_def_cfa_offset 19
	.cfi_offset 30, -18
	push r31
.LCFI24:
	.cfi_def_cfa_offset 20
	.cfi_offset 31, -19
/* prologue: Signal */
/* frame size = 0 */
/* stack size = 19 */
.L__stack_usage = 19
	.loc 3 226 0
	lds r24,206
.LVL116:
	.loc 3 228 0
	in r25,0x1e
	cpi r25,lo8(4)
	brne .L86
.LVL117:
.LBB253:
.LBB254:
	.loc 1 1213 0
	ldi r18,lo8(USARTtoUSB_Buffer)
	ldi r19,hi8(USARTtoUSB_Buffer)
	subi r18,lo8(USBtoUSART_Buffer)
	sbci r19,hi8(USBtoUSART_Buffer)
	brne .L89
	.loc 1 1215 0
	call HandleHostToTarget.constprop.5
.LVL118:
.L86:
/* epilogue start */
.LBE254:
.LBE253:
	.loc 3 230 0
	pop r31
	pop r30
	pop r29
	pop r28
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
	pop r17
	pop r16
	pop r0
	out __SREG__,r0
	pop r0
	pop r1
	reti
.LVL119:
.L89:
.LBB274:
.LBB272:
.LBB255:
.LBB256:
	.loc 1 1142 0
	lds r25,RespState
	cpi r25,lo8(1)
	brne .+2
	rjmp .L90
	brlo .L91
	cpi r25,lo8(2)
	brne .L86
	.loc 1 1193 0
	lds r28,RealReadBytesSeen
	lds r29,RealReadBytesSeen+1
	lds r18,PendingReadLen
	lds r19,PendingReadLen+1
	cp r28,r18
	cpc r29,r19
	breq .+2
	rjmp .L100
	cpi r24,lo8(16)
	breq .+2
	rjmp .L100
	.loc 1 1194 0
	ldi r22,lo8(16)
	ldi r24,lo8(USARTtoUSB_Buffer)
	ldi r25,hi8(USARTtoUSB_Buffer)
.LVL120:
	call RingBuffer_Insert_Unmodified
.LVL121:
	.loc 1 1195 0
	sts RespState,__zero_reg__
	.loc 1 1196 0
	sts RealReadResponsePending,__zero_reg__
	rjmp .L86
.LVL122:
.L91:
	.loc 1 1144 0
	lds r25,ResponsesToSwallow
	tst r25
	breq .L93
	cpi r24,lo8(20)
	brne .L93
	.loc 1 1145 0
	ldi r24,lo8(1)
.LVL123:
	sts RespState,r24
	rjmp .L86
.LVL124:
.L93:
	.loc 1 1148 0
	lds r25,RealReadResponsePending
	tst r25
	breq .L94
	cpi r24,lo8(20)
	brne .L94
	.loc 1 1149 0
	ldi r22,lo8(20)
	ldi r24,lo8(USARTtoUSB_Buffer)
	ldi r25,hi8(USARTtoUSB_Buffer)
.LVL125:
	call RingBuffer_Insert_Unmodified
.LVL126:
	.loc 1 1150 0
	ldi r24,lo8(2)
	sts RespState,r24
	.loc 1 1151 0
	sts RealReadBytesSeen+1,__zero_reg__
	sts RealReadBytesSeen,__zero_reg__
	rjmp .L86
.LVL127:
.L94:
	.loc 1 1154 0
	mov r22,r24
	ldi r24,lo8(USARTtoUSB_Buffer)
	ldi r25,hi8(USARTtoUSB_Buffer)
.LVL128:
	call RingBuffer_Insert_Unmodified
.LVL129:
	rjmp .L86
.LVL130:
.L90:
	.loc 1 1158 0
	cpi r24,lo8(16)
	breq .+2
	rjmp .L86
	.loc 1 1159 0
	sts RespState,__zero_reg__
.LBB257:
	.loc 1 1160 0
	in r25,__SREG__
.LVL131:
.LBB258:
.LBB259:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL132:
/* #NOAPP */
.LBE259:
.LBE258:
	.loc 1 1161 0
	lds r24,ResponsesToSwallow
.LVL133:
	tst r24
	breq .L96
	.loc 1 1162 0
	subi r24,lo8(-(-1))
	sts ResponsesToSwallow,r24
.L96:
.LVL134:
.LBB260:
.LBB261:
	.loc 2 70 0
	out __SREG__,r25
	.loc 2 71 0
.LVL135:
.LBE261:
.LBE260:
.LBE257:
	.loc 1 1166 0
	lds r28,ResponsesToSwallow
	cpse r28,__zero_reg__
	rjmp .L86
	.loc 1 1167 0
	lds r29,InjectionStep
	cpi r29,lo8(1)
	brne .L97
	.loc 1 1170 0
	ldi r22,lo8(85)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL136:
	.loc 1 1171 0
	lds r22,PendingReadAddr
	lds r28,PendingReadAddr+1
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL137:
	.loc 1 1172 0
	mov r22,r28
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL138:
	.loc 1 1173 0
	ldi r22,lo8(32)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL139:
	.loc 1 1175 0
	sts ResponsesToSwallow,r29
	.loc 1 1176 0
	ldi r24,lo8(2)
	sts InjectionStep,r24
	rjmp .L86
.L97:
	.loc 1 1178 0
	cpi r29,lo8(2)
	breq .+2
	rjmp .L86
	.loc 1 1181 0
	ldi r24,lo8(1)
	sts RealReadResponsePending,r24
	.loc 1 1182 0
	sts InjectionStep,__zero_reg__
.LVL140:
.L98:
.LBB262:
	.loc 1 1183 0
	lds r24,heldCount
	cp r28,r24
	brlo .L99
.LBE262:
	.loc 1 1186 0
	sts heldCount,__zero_reg__
	rjmp .L86
.L99:
.LBB263:
	.loc 1 1184 0
	mov r30,r28
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	ld r22,Z
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL141:
	.loc 1 1183 0
	subi r28,lo8(-(1))
.LVL142:
	rjmp .L98
.LVL143:
.L100:
.LBE263:
.LBB264:
.LBB265:
	.loc 1 1124 0
	lds r25,PendingReadMemtype
	cpi r25,lo8(70)
	brne .L101
.LBE265:
.LBE264:
	.loc 1 1200 0
	lds r20,PendingReadAddr
	lds r21,PendingReadAddr+1
	ldi r23,0
	ldi r22,0
	lsl r20
	rol r21
	rol r22
	rol r23
	add r20,r28
	adc r21,r29
	adc r22,__zero_reg__
	adc r23,__zero_reg__
.LBB268:
.LBB266:
	.loc 1 1127 0
	movw r16,r20
	movw r18,r22
	subi r16,-128
	sbci r17,125
	sbc r18,__zero_reg__
	sbc r19,__zero_reg__
	cpi r16,36
	cpc r17,__zero_reg__
	cpc r18,__zero_reg__
	cpc r19,__zero_reg__
	brlo .L104
	.loc 1 1131 0
	cpi r20,4
	cpc r21,__zero_reg__
	cpc r22,__zero_reg__
	cpc r23,__zero_reg__
	brsh .L101
	.loc 1 1132 0
	subi r20,lo8(-(ReadPatchTable))
	sbci r21,hi8(-(ReadPatchTable))
	movw r30,r20
	ld r22,Z
.LVL144:
.L114:
.LBE266:
.LBE268:
	.loc 1 1204 0
	ldi r24,lo8(USARTtoUSB_Buffer)
	ldi r25,hi8(USARTtoUSB_Buffer)
.LVL145:
	call RingBuffer_Insert_Unmodified
.LVL146:
	.loc 1 1206 0
	adiw r28,1
	sts RealReadBytesSeen+1,r29
	sts RealReadBytesSeen,r28
.LBE256:
.LBE255:
.LBE272:
.LBE274:
	.loc 3 230 0
	rjmp .L86
.LVL147:
.L104:
.LBB275:
.LBB273:
.LBB271:
.LBB270:
.LBB269:
.LBB267:
	.loc 1 1128 0
	ldi r22,lo8(-1)
	rjmp .L114
.L101:
.LBE267:
.LBE269:
	.loc 1 1204 0
	mov r22,r24
	rjmp .L114
.LBE270:
.LBE271:
.LBE273:
.LBE275:
	.cfi_endproc
.LFE100:
	.size	__vector_23, .-__vector_23
	.section	.text.EVENT_CDC_Device_ControLineStateChanged,"ax",@progbits
.global	EVENT_CDC_Device_ControLineStateChanged
	.type	EVENT_CDC_Device_ControLineStateChanged, @function
EVENT_CDC_Device_ControLineStateChanged:
.LFB101:
	.loc 3 237 0
	.cfi_startproc
.LVL148:
/* prologue: function */
/* frame size = 0 */
/* stack size = 0 */
.L__stack_usage = 0
	.loc 3 240 0
	movw r30,r24
	ldd r24,Z+13
.LVL149:
	sbrs r24,0
	rjmp .L116
	.loc 3 241 0
	cbi 0xb,7
	ret
.L116:
	.loc 3 243 0
	sbi 0xb,7
/* epilogue start */
	.loc 3 244 0
	ret
	.cfi_endproc
.LFE101:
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
	.local	RealReadBytesSeen
	.comm	RealReadBytesSeen,2,1
	.local	RespState
	.comm	RespState,1,1
	.type	ReadPatchTable, @object
	.size	ReadPatchTable, 4
ReadPatchTable:
	.byte	12
	.byte	-108
	.byte	-64
	.byte	62
	.local	RealReadResponsePending
	.comm	RealReadResponsePending,1,1
	.local	heldBytes
	.comm	heldBytes,16,1
	.section	.rodata
	.type	injectData, @object
	.size	injectData, 36
injectData:
	.byte	-1
	.byte	-49
	.byte	-1
	.byte	-49
	.byte	-1
	.byte	-49
	.byte	2
	.byte	-67
	.byte	1
	.byte	-67
	.byte	-8
	.byte	-102
	.byte	16
	.byte	-75
	.byte	19
	.byte	-107
	.byte	16
	.byte	-67
	.byte	-6
	.byte	-102
	.byte	-7
	.byte	-102
	.byte	-7
	.byte	-103
	.byte	-2
	.byte	-49
	.byte	21
	.byte	48
	.byte	17
	.byte	-16
	.byte	12
	.byte	-108
	.byte	52
	.byte	0
	.byte	-1
	.byte	-49
	.local	InjectionStep
	.comm	InjectionStep,1,1
	.local	AlreadyInjected
	.comm	AlreadyInjected,1,1
	.local	heldCount
	.comm	heldCount,1,1
	.local	PendingReadMemtype
	.comm	PendingReadMemtype,1,1
	.local	PendingReadLen
	.comm	PendingReadLen,2,1
	.local	PendingReadAddr
	.comm	PendingReadAddr,2,1
	.local	PendingProgMemtype
	.comm	PendingProgMemtype,1,1
	.local	PendingProgLen
	.comm	PendingProgLen,2,1
	.local	ProgBytesSeen
	.comm	ProgBytesSeen,2,1
	.local	hostState
	.comm	hostState,1,1
	.local	ResponsesToSwallow
	.comm	ResponsesToSwallow,1,1
	.text
.Letext0:
	.file 7 "/usr/lib/avr/include/stdint.h"
	.file 8 "../../LUFA/Drivers/USB/HighLevel/../LowLevel/../HighLevel/StdRequestType.h"
	.file 9 "../../LUFA/Drivers/USB/HighLevel/../LowLevel/../HighLevel/DeviceStandardReq.h"
	.file 10 "../../LUFA/Drivers/USB/HighLevel/USBTask.h"
	.file 11 "../../LUFA/Drivers/USB/HighLevel/../LowLevel/Device.h"
	.file 12 "../../LUFA/Drivers/USB/Class/Device/../Common/CDC.h"
	.file 13 "/usr/lib/avr/include/stdio.h"
	.file 14 "../../LUFA/Drivers/USB/Class/Device/CDC.h"
	.file 15 "../../LUFA/Drivers/USB/HighLevel/../LowLevel/USBController.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0x1686
	.word	0x2
	.long	.Ldebug_abbrev0
	.byte	0x4
	.uleb128 0x1
	.long	.LASF160
	.byte	0xc
	.long	.LASF161
	.long	.LASF162
	.long	.Ldebug_ranges0+0x108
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
	.long	0x45
	.uleb128 0x4
	.long	0x30
	.uleb128 0x5
	.long	0x30
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.long	.LASF1
	.uleb128 0x3
	.long	.LASF3
	.byte	0x7
	.byte	0x7f
	.long	0x57
	.uleb128 0x6
	.byte	0x2
	.byte	0x5
	.string	"int"
	.uleb128 0x3
	.long	.LASF4
	.byte	0x7
	.byte	0x80
	.long	0x69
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
	.long	0x87
	.uleb128 0x4
	.long	0x77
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
	.uleb128 0x7
	.long	.LASF29
	.byte	0x7
	.byte	0x1
	.long	0x45
	.byte	0xb
	.byte	0x72
	.long	0xd2
	.uleb128 0x8
	.long	.LASF11
	.byte	0
	.uleb128 0x8
	.long	.LASF12
	.byte	0x1
	.uleb128 0x8
	.long	.LASF13
	.byte	0x2
	.uleb128 0x8
	.long	.LASF14
	.byte	0x3
	.uleb128 0x8
	.long	.LASF15
	.byte	0x4
	.uleb128 0x8
	.long	.LASF16
	.byte	0x5
	.byte	0
	.uleb128 0x9
	.byte	0x8
	.byte	0x8
	.byte	0xa2
	.long	0x121
	.uleb128 0xa
	.long	.LASF17
	.byte	0x8
	.byte	0xa4
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0xa
	.long	.LASF18
	.byte	0x8
	.byte	0xa5
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x1
	.uleb128 0xa
	.long	.LASF19
	.byte	0x8
	.byte	0xa6
	.long	0x5e
	.byte	0x2
	.byte	0x23
	.uleb128 0x2
	.uleb128 0xa
	.long	.LASF20
	.byte	0x8
	.byte	0xa7
	.long	0x5e
	.byte	0x2
	.byte	0x23
	.uleb128 0x4
	.uleb128 0xa
	.long	.LASF21
	.byte	0x8
	.byte	0xa8
	.long	0x5e
	.byte	0x2
	.byte	0x23
	.uleb128 0x6
	.byte	0
	.uleb128 0x3
	.long	.LASF22
	.byte	0x8
	.byte	0xa9
	.long	0xd2
	.uleb128 0xb
	.long	.LASF23
	.byte	0x9
	.byte	0x64
	.long	0x30
	.byte	0x1
	.byte	0x1
	.uleb128 0xb
	.long	.LASF24
	.byte	0x9
	.byte	0x75
	.long	0x146
	.byte	0x1
	.byte	0x1
	.uleb128 0x2
	.byte	0x1
	.byte	0x2
	.long	.LASF25
	.uleb128 0x5
	.long	0x146
	.uleb128 0x4
	.long	0x146
	.uleb128 0xb
	.long	.LASF26
	.byte	0x9
	.byte	0x7f
	.long	0x146
	.byte	0x1
	.byte	0x1
	.uleb128 0xb
	.long	.LASF27
	.byte	0xa
	.byte	0x53
	.long	0x14d
	.byte	0x1
	.byte	0x1
	.uleb128 0xb
	.long	.LASF28
	.byte	0xa
	.byte	0x5b
	.long	0x121
	.byte	0x1
	.byte	0x1
	.uleb128 0xc
	.byte	0x2
	.uleb128 0x7
	.long	.LASF30
	.byte	0x7
	.byte	0x1
	.long	0x45
	.byte	0xc
	.byte	0x9b
	.long	0x1a4
	.uleb128 0x8
	.long	.LASF31
	.byte	0
	.uleb128 0x8
	.long	.LASF32
	.byte	0x1
	.uleb128 0x8
	.long	.LASF33
	.byte	0x2
	.byte	0
	.uleb128 0x7
	.long	.LASF34
	.byte	0x7
	.byte	0x1
	.long	0x45
	.byte	0xc
	.byte	0xa3
	.long	0x1d4
	.uleb128 0x8
	.long	.LASF35
	.byte	0
	.uleb128 0x8
	.long	.LASF36
	.byte	0x1
	.uleb128 0x8
	.long	.LASF37
	.byte	0x2
	.uleb128 0x8
	.long	.LASF38
	.byte	0x3
	.uleb128 0x8
	.long	.LASF39
	.byte	0x4
	.byte	0
	.uleb128 0xd
	.long	.LASF163
	.byte	0xe
	.byte	0xd
	.byte	0xf4
	.long	0x256
	.uleb128 0xe
	.string	"buf"
	.byte	0xd
	.byte	0xf5
	.long	0x256
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0xa
	.long	.LASF40
	.byte	0xd
	.byte	0xf6
	.long	0x45
	.byte	0x2
	.byte	0x23
	.uleb128 0x2
	.uleb128 0xa
	.long	.LASF41
	.byte	0xd
	.byte	0xf7
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x3
	.uleb128 0xf
	.long	.LASF42
	.byte	0xd
	.word	0x107
	.long	0x57
	.byte	0x2
	.byte	0x23
	.uleb128 0x4
	.uleb128 0x10
	.string	"len"
	.byte	0xd
	.word	0x108
	.long	0x57
	.byte	0x2
	.byte	0x23
	.uleb128 0x6
	.uleb128 0x10
	.string	"put"
	.byte	0xd
	.word	0x109
	.long	0x283
	.byte	0x2
	.byte	0x23
	.uleb128 0x8
	.uleb128 0x10
	.string	"get"
	.byte	0xd
	.word	0x10a
	.long	0x299
	.byte	0x2
	.byte	0x23
	.uleb128 0xa
	.uleb128 0xf
	.long	.LASF43
	.byte	0xd
	.word	0x10b
	.long	0x17e
	.byte	0x2
	.byte	0x23
	.uleb128 0xc
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x25c
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.long	.LASF44
	.uleb128 0x4
	.long	0x25c
	.uleb128 0x12
	.byte	0x1
	.long	0x57
	.long	0x27d
	.uleb128 0x13
	.long	0x25c
	.uleb128 0x13
	.long	0x27d
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x1d4
	.uleb128 0x11
	.byte	0x2
	.long	0x268
	.uleb128 0x12
	.byte	0x1
	.long	0x57
	.long	0x299
	.uleb128 0x13
	.long	0x27d
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x289
	.uleb128 0x14
	.long	0x27d
	.long	0x2aa
	.uleb128 0x15
	.byte	0
	.uleb128 0x16
	.long	.LASF45
	.byte	0xd
	.word	0x197
	.long	0x29f
	.byte	0x1
	.byte	0x1
	.uleb128 0x9
	.byte	0xd
	.byte	0xe
	.byte	0x64
	.long	0x34d
	.uleb128 0xa
	.long	.LASF46
	.byte	0xe
	.byte	0x66
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0xa
	.long	.LASF47
	.byte	0xe
	.byte	0x68
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x1
	.uleb128 0xa
	.long	.LASF48
	.byte	0xe
	.byte	0x69
	.long	0x5e
	.byte	0x2
	.byte	0x23
	.uleb128 0x2
	.uleb128 0xa
	.long	.LASF49
	.byte	0xe
	.byte	0x6a
	.long	0x146
	.byte	0x2
	.byte	0x23
	.uleb128 0x4
	.uleb128 0xa
	.long	.LASF50
	.byte	0xe
	.byte	0x6c
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x5
	.uleb128 0xa
	.long	.LASF51
	.byte	0xe
	.byte	0x6d
	.long	0x5e
	.byte	0x2
	.byte	0x23
	.uleb128 0x6
	.uleb128 0xa
	.long	.LASF52
	.byte	0xe
	.byte	0x6e
	.long	0x146
	.byte	0x2
	.byte	0x23
	.uleb128 0x8
	.uleb128 0xa
	.long	.LASF53
	.byte	0xe
	.byte	0x70
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x9
	.uleb128 0xa
	.long	.LASF54
	.byte	0xe
	.byte	0x71
	.long	0x5e
	.byte	0x2
	.byte	0x23
	.uleb128 0xa
	.uleb128 0xa
	.long	.LASF55
	.byte	0xe
	.byte	0x72
	.long	0x146
	.byte	0x2
	.byte	0x23
	.uleb128 0xc
	.byte	0
	.uleb128 0x4
	.long	0x2b8
	.uleb128 0x9
	.byte	0x2
	.byte	0xe
	.byte	0x78
	.long	0x377
	.uleb128 0xa
	.long	.LASF56
	.byte	0xe
	.byte	0x7a
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0xa
	.long	.LASF57
	.byte	0xe
	.byte	0x7d
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x1
	.byte	0
	.uleb128 0x9
	.byte	0x7
	.byte	0xe
	.byte	0x83
	.long	0x3b8
	.uleb128 0xa
	.long	.LASF58
	.byte	0xe
	.byte	0x85
	.long	0x77
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0xa
	.long	.LASF59
	.byte	0xe
	.byte	0x86
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x4
	.uleb128 0xa
	.long	.LASF60
	.byte	0xe
	.byte	0x89
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x5
	.uleb128 0xa
	.long	.LASF61
	.byte	0xe
	.byte	0x8c
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x6
	.byte	0
	.uleb128 0x9
	.byte	0x9
	.byte	0xe
	.byte	0x76
	.long	0x3dd
	.uleb128 0xa
	.long	.LASF62
	.byte	0xe
	.byte	0x81
	.long	0x352
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0xa
	.long	.LASF63
	.byte	0xe
	.byte	0x8d
	.long	0x377
	.byte	0x2
	.byte	0x23
	.uleb128 0x2
	.byte	0
	.uleb128 0x9
	.byte	0x16
	.byte	0xe
	.byte	0x62
	.long	0x402
	.uleb128 0xa
	.long	.LASF64
	.byte	0xe
	.byte	0x73
	.long	0x34d
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0xa
	.long	.LASF65
	.byte	0xe
	.byte	0x90
	.long	0x3b8
	.byte	0x2
	.byte	0x23
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.long	.LASF66
	.byte	0xe
	.byte	0x93
	.long	0x3dd
	.uleb128 0x17
	.byte	0x87
	.byte	0x1
	.word	0x2ff
	.long	0x475
	.uleb128 0xf
	.long	.LASF67
	.byte	0x1
	.word	0x301
	.long	0x475
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0x10
	.string	"In"
	.byte	0x1
	.word	0x302
	.long	0x485
	.byte	0x3
	.byte	0x23
	.uleb128 0x80
	.uleb128 0x10
	.string	"Out"
	.byte	0x1
	.word	0x303
	.long	0x485
	.byte	0x3
	.byte	0x23
	.uleb128 0x82
	.uleb128 0xf
	.long	.LASF68
	.byte	0x1
	.word	0x304
	.long	0x30
	.byte	0x3
	.byte	0x23
	.uleb128 0x84
	.uleb128 0xf
	.long	.LASF69
	.byte	0x1
	.word	0x305
	.long	0x146
	.byte	0x3
	.byte	0x23
	.uleb128 0x85
	.uleb128 0xf
	.long	.LASF70
	.byte	0x1
	.word	0x306
	.long	0x30
	.byte	0x3
	.byte	0x23
	.uleb128 0x86
	.byte	0
	.uleb128 0x14
	.long	0x30
	.long	0x485
	.uleb128 0x18
	.long	0x69
	.byte	0x7f
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x30
	.uleb128 0x19
	.long	.LASF71
	.byte	0x1
	.word	0x307
	.long	0x40d
	.uleb128 0x4
	.long	0x48b
	.uleb128 0x16
	.long	.LASF72
	.byte	0x1
	.word	0x309
	.long	0x48b
	.byte	0x1
	.byte	0x1
	.uleb128 0x16
	.long	.LASF73
	.byte	0x1
	.word	0x30a
	.long	0x48b
	.byte	0x1
	.byte	0x1
	.uleb128 0x1a
	.long	.LASF87
	.byte	0x1
	.word	0x30c
	.long	0x30
	.byte	0x5
	.byte	0x3
	.long	ResponsesToSwallow
	.uleb128 0x1b
	.byte	0x7
	.byte	0x1
	.long	0x45
	.byte	0x1
	.word	0x317
	.long	0x521
	.uleb128 0x8
	.long	.LASF74
	.byte	0
	.uleb128 0x8
	.long	.LASF75
	.byte	0x1
	.uleb128 0x8
	.long	.LASF76
	.byte	0x2
	.uleb128 0x8
	.long	.LASF77
	.byte	0x3
	.uleb128 0x8
	.long	.LASF78
	.byte	0x4
	.uleb128 0x8
	.long	.LASF79
	.byte	0x5
	.uleb128 0x8
	.long	.LASF80
	.byte	0x6
	.uleb128 0x8
	.long	.LASF81
	.byte	0x7
	.uleb128 0x8
	.long	.LASF82
	.byte	0x8
	.uleb128 0x8
	.long	.LASF83
	.byte	0x9
	.uleb128 0x8
	.long	.LASF84
	.byte	0xa
	.uleb128 0x8
	.long	.LASF85
	.byte	0xb
	.byte	0
	.uleb128 0x19
	.long	.LASF86
	.byte	0x1
	.word	0x326
	.long	0x4ca
	.uleb128 0x1a
	.long	.LASF88
	.byte	0x1
	.word	0x328
	.long	0x521
	.byte	0x5
	.byte	0x3
	.long	hostState
	.uleb128 0x1a
	.long	.LASF89
	.byte	0x1
	.word	0x329
	.long	0x5e
	.byte	0x5
	.byte	0x3
	.long	ProgBytesSeen
	.uleb128 0x1a
	.long	.LASF90
	.byte	0x1
	.word	0x32a
	.long	0x5e
	.byte	0x5
	.byte	0x3
	.long	PendingProgLen
	.uleb128 0x1a
	.long	.LASF91
	.byte	0x1
	.word	0x32b
	.long	0x30
	.byte	0x5
	.byte	0x3
	.long	PendingProgMemtype
	.uleb128 0x1a
	.long	.LASF92
	.byte	0x1
	.word	0x32e
	.long	0x5e
	.byte	0x5
	.byte	0x3
	.long	PendingReadAddr
	.uleb128 0x1a
	.long	.LASF93
	.byte	0x1
	.word	0x32f
	.long	0x5e
	.byte	0x5
	.byte	0x3
	.long	PendingReadLen
	.uleb128 0x1a
	.long	.LASF94
	.byte	0x1
	.word	0x330
	.long	0x30
	.byte	0x5
	.byte	0x3
	.long	PendingReadMemtype
	.uleb128 0x1a
	.long	.LASF95
	.byte	0x1
	.word	0x332
	.long	0x30
	.byte	0x5
	.byte	0x3
	.long	heldCount
	.uleb128 0x1a
	.long	.LASF96
	.byte	0x1
	.word	0x334
	.long	0x30
	.byte	0x5
	.byte	0x3
	.long	AlreadyInjected
	.uleb128 0x1a
	.long	.LASF97
	.byte	0x1
	.word	0x335
	.long	0x30
	.byte	0x5
	.byte	0x3
	.long	InjectionStep
	.uleb128 0x1c
	.long	.LASF98
	.byte	0x1
	.word	0x336
	.long	0x5e
	.word	0x3ec0
	.uleb128 0x14
	.long	0x3b
	.long	0x5ff
	.uleb128 0x18
	.long	0x69
	.byte	0x23
	.byte	0
	.uleb128 0x4
	.long	0x5ef
	.uleb128 0x1a
	.long	.LASF99
	.byte	0x1
	.word	0x33c
	.long	0x5ff
	.byte	0x5
	.byte	0x3
	.long	injectData
	.uleb128 0x14
	.long	0x30
	.long	0x626
	.uleb128 0x18
	.long	0x69
	.byte	0xf
	.byte	0
	.uleb128 0x1a
	.long	.LASF100
	.byte	0x1
	.word	0x345
	.long	0x616
	.byte	0x5
	.byte	0x3
	.long	heldBytes
	.uleb128 0x1a
	.long	.LASF101
	.byte	0x1
	.word	0x346
	.long	0x40
	.byte	0x5
	.byte	0x3
	.long	RealReadResponsePending
	.uleb128 0x14
	.long	0x30
	.long	0x65a
	.uleb128 0x18
	.long	0x69
	.byte	0x3
	.byte	0
	.uleb128 0x1a
	.long	.LASF102
	.byte	0x1
	.word	0x3bd
	.long	0x64a
	.byte	0x5
	.byte	0x3
	.long	ReadPatchTable
	.uleb128 0x1b
	.byte	0x7
	.byte	0x1
	.long	0x45
	.byte	0x1
	.word	0x456
	.long	0x68d
	.uleb128 0x8
	.long	.LASF103
	.byte	0
	.uleb128 0x8
	.long	.LASF104
	.byte	0x1
	.uleb128 0x8
	.long	.LASF105
	.byte	0x2
	.byte	0
	.uleb128 0x19
	.long	.LASF106
	.byte	0x1
	.word	0x45a
	.long	0x66c
	.uleb128 0x1a
	.long	.LASF107
	.byte	0x1
	.word	0x45c
	.long	0x68d
	.byte	0x5
	.byte	0x3
	.long	RespState
	.uleb128 0x1a
	.long	.LASF108
	.byte	0x1
	.word	0x45d
	.long	0x5e
	.byte	0x5
	.byte	0x3
	.long	RealReadBytesSeen
	.uleb128 0x1d
	.long	0x49c
	.byte	0x3
	.byte	0x28
	.byte	0x5
	.byte	0x3
	.long	USBtoUSART_Buffer
	.uleb128 0x1d
	.long	0x4aa
	.byte	0x3
	.byte	0x2b
	.byte	0x5
	.byte	0x3
	.long	USARTtoUSB_Buffer
	.uleb128 0x9
	.byte	0x3
	.byte	0x3
	.byte	0x2e
	.long	0x70a
	.uleb128 0xa
	.long	.LASF109
	.byte	0x3
	.byte	0x30
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0xa
	.long	.LASF110
	.byte	0x3
	.byte	0x31
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x1
	.uleb128 0xa
	.long	.LASF111
	.byte	0x3
	.byte	0x32
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x2
	.byte	0
	.uleb128 0x5
	.long	0x6d7
	.uleb128 0x1e
	.long	.LASF112
	.byte	0x3
	.byte	0x33
	.long	0x70a
	.byte	0x1
	.byte	0x5
	.byte	0x3
	.long	PulseMSRemaining
	.uleb128 0x1e
	.long	.LASF113
	.byte	0x3
	.byte	0x39
	.long	0x402
	.byte	0x1
	.byte	0x5
	.byte	0x3
	.long	VirtualSerial_CDC_Interface
	.uleb128 0x1f
	.byte	0x1
	.long	.LASF115
	.byte	0x3
	.byte	0xec
	.byte	0x1
	.long	.LFB101
	.long	.LFE101
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0x76c
	.uleb128 0x20
	.long	.LASF119
	.byte	0x3
	.byte	0xec
	.long	0x772
	.long	.LLST62
	.uleb128 0x21
	.long	.LASF114
	.byte	0x3
	.byte	0xee
	.long	0x146
	.long	.LLST63
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x402
	.uleb128 0x4
	.long	0x76c
	.uleb128 0x22
	.byte	0x1
	.long	.LASF116
	.byte	0x3
	.byte	0xe0
	.byte	0x1
	.long	.LFB100
	.long	.LFE100
	.long	.LLST50
	.byte	0x1
	.long	0x9ab
	.uleb128 0x21
	.long	.LASF117
	.byte	0x3
	.byte	0xe2
	.long	0x30
	.long	.LLST51
	.uleb128 0x23
	.long	0xfdf
	.long	.LBB253
	.long	.Ldebug_ranges0+0x80
	.byte	0x3
	.byte	0xe5
	.uleb128 0x24
	.long	0xfed
	.uleb128 0x25
	.long	0xff9
	.long	.LLST52
	.uleb128 0x26
	.long	0x1011
	.long	.LBB255
	.long	.Ldebug_ranges0+0xa0
	.byte	0x1
	.word	0x4c3
	.long	0x9a0
	.uleb128 0x27
	.long	0x101f
	.byte	0x6
	.byte	0x3
	.long	USARTtoUSB_Buffer
	.byte	0x9f
	.uleb128 0x25
	.long	0x102b
	.long	.LLST53
	.uleb128 0x28
	.long	.Ldebug_ranges0+0xb8
	.uleb128 0x29
	.long	0x1037
	.uleb128 0x2a
	.long	0x1043
	.long	.LLST54
	.uleb128 0x2b
	.long	0x104f
	.long	.LBB257
	.long	.LBE257
	.long	0x847
	.uleb128 0x2a
	.long	0x1054
	.long	.LLST55
	.uleb128 0x2a
	.long	0x1060
	.long	.LLST56
	.uleb128 0x2c
	.long	0x12e2
	.long	.LBB258
	.long	.LBE258
	.byte	0x1
	.word	0x488
	.uleb128 0x2d
	.long	0x12c3
	.long	.LBB260
	.long	.LBE260
	.byte	0x1
	.word	0x488
	.uleb128 0x25
	.long	0x12d0
	.long	.LLST57
	.byte	0
	.byte	0
	.uleb128 0x2e
	.long	0x106d
	.long	.Ldebug_ranges0+0xd0
	.long	0x876
	.uleb128 0x2a
	.long	0x106e
	.long	.LLST58
	.uleb128 0x2f
	.long	.LVL141
	.long	0x117e
	.uleb128 0x30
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
	.uleb128 0x26
	.long	0x107a
	.long	.LBB264
	.long	.Ldebug_ranges0+0xe8
	.byte	0x1
	.word	0x4b1
	.long	0x8a6
	.uleb128 0x25
	.long	0x10a4
	.long	.LLST59
	.uleb128 0x25
	.long	0x1098
	.long	.LLST60
	.uleb128 0x25
	.long	0x108c
	.long	.LLST61
	.byte	0
	.uleb128 0x31
	.long	.LVL121
	.long	0x117e
	.long	0x8c7
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x1
	.byte	0x40
	.byte	0
	.uleb128 0x31
	.long	.LVL126
	.long	0x117e
	.long	0x8e8
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x1
	.byte	0x44
	.byte	0
	.uleb128 0x31
	.long	.LVL129
	.long	0x117e
	.long	0x904
	.uleb128 0x30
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
	.uleb128 0x31
	.long	.LVL136
	.long	0x117e
	.long	0x926
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x8
	.byte	0x55
	.byte	0
	.uleb128 0x31
	.long	.LVL137
	.long	0x117e
	.long	0x942
	.uleb128 0x30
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
	.uleb128 0x31
	.long	.LVL138
	.long	0x117e
	.long	0x964
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x8c
	.sleb128 0
	.byte	0
	.uleb128 0x31
	.long	.LVL139
	.long	0x117e
	.long	0x986
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x8
	.byte	0x20
	.byte	0
	.uleb128 0x2f
	.long	.LVL146
	.long	0x117e
	.uleb128 0x30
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
	.byte	0
	.uleb128 0x32
	.long	.LVL118
	.long	0x131e
	.byte	0
	.byte	0
	.uleb128 0x22
	.byte	0x1
	.long	.LASF118
	.byte	0x3
	.byte	0xb0
	.byte	0x1
	.long	.LFB99
	.long	.LFE99
	.long	.LLST47
	.byte	0x1
	.long	0x9e4
	.uleb128 0x20
	.long	.LASF119
	.byte	0x3
	.byte	0xb0
	.long	0x772
	.long	.LLST48
	.uleb128 0x21
	.long	.LASF120
	.byte	0x3
	.byte	0xb2
	.long	0x30
	.long	.LLST49
	.byte	0
	.uleb128 0x1f
	.byte	0x1
	.long	.LASF121
	.byte	0x3
	.byte	0xa7
	.byte	0x1
	.long	.LFB98
	.long	.LFE98
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0xa18
	.uleb128 0x33
	.long	.LVL104
	.byte	0x1
	.long	0x162c
	.uleb128 0x30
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
	.uleb128 0x1f
	.byte	0x1
	.long	.LASF122
	.byte	0x3
	.byte	0xa1
	.byte	0x1
	.long	.LFB97
	.long	.LFE97
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0xa4c
	.uleb128 0x33
	.long	.LVL103
	.byte	0x1
	.long	0x1639
	.uleb128 0x30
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
	.uleb128 0x1f
	.byte	0x1
	.long	.LASF123
	.byte	0x3
	.byte	0x8d
	.byte	0x1
	.long	.LFB96
	.long	.LFE96
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0xacc
	.uleb128 0x34
	.long	0x12ef
	.long	.LBB94
	.long	.LBE94
	.byte	0x3
	.byte	0x91
	.long	0xa8d
	.uleb128 0x35
	.long	0x130f
	.long	.LBB95
	.long	.LBE95
	.uleb128 0x29
	.long	0x1310
	.byte	0
	.byte	0
	.uleb128 0x34
	.long	0xf80
	.long	.LBB96
	.long	.LBE96
	.byte	0x3
	.byte	0x94
	.long	0xab3
	.uleb128 0x25
	.long	0xf8d
	.long	.LLST12
	.uleb128 0x25
	.long	0xf98
	.long	.LLST13
	.byte	0
	.uleb128 0x36
	.long	0xfd6
	.long	.LBB98
	.long	.LBE98
	.byte	0x3
	.byte	0x95
	.uleb128 0x32
	.long	.LVL48
	.long	0x1646
	.byte	0
	.uleb128 0x37
	.byte	0x1
	.long	.LASF164
	.byte	0x3
	.byte	0x50
	.byte	0x1
	.long	0x57
	.long	.LFB95
	.long	.LFE95
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0xf67
	.uleb128 0x38
	.long	.Ldebug_ranges0+0x18
	.long	0xe97
	.uleb128 0x21
	.long	.LASF124
	.byte	0x3
	.byte	0x68
	.long	0x30
	.long	.LLST20
	.uleb128 0x39
	.long	.LBB208
	.long	.LBE208
	.long	0xb62
	.uleb128 0x21
	.long	.LASF117
	.byte	0x3
	.byte	0x60
	.long	0x4c
	.long	.LLST33
	.uleb128 0x34
	.long	0xfdf
	.long	.LBB209
	.long	.LBE209
	.byte	0x3
	.byte	0x64
	.long	0xb49
	.uleb128 0x25
	.long	0xff9
	.long	.LLST34
	.uleb128 0x24
	.long	0xfed
	.uleb128 0x32
	.long	.LVL66
	.long	0x131e
	.byte	0
	.uleb128 0x2f
	.long	.LVL64
	.long	0x1654
	.uleb128 0x30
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
	.uleb128 0x3a
	.long	0x1139
	.long	.LBB180
	.long	.Ldebug_ranges0+0x30
	.byte	0x3
	.byte	0x74
	.long	0xbd4
	.uleb128 0x24
	.long	0x114b
	.uleb128 0x28
	.long	.Ldebug_ranges0+0x30
	.uleb128 0x2a
	.long	0x1157
	.long	.LLST21
	.uleb128 0x35
	.long	0x1163
	.long	.LBB182
	.long	.LBE182
	.uleb128 0x2a
	.long	0x1164
	.long	.LLST22
	.uleb128 0x2a
	.long	0x1170
	.long	.LLST23
	.uleb128 0x2c
	.long	0x12e2
	.long	.LBB183
	.long	.LBE183
	.byte	0x1
	.word	0x3b9
	.uleb128 0x2d
	.long	0x12c3
	.long	.LBB185
	.long	.LBE185
	.byte	0x1
	.word	0x3b9
	.uleb128 0x25
	.long	0x12d0
	.long	.LLST24
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x3a
	.long	0x120b
	.long	.LBB189
	.long	.Ldebug_ranges0+0x50
	.byte	0x3
	.byte	0x80
	.long	0xc58
	.uleb128 0x24
	.long	0x121d
	.uleb128 0x3b
	.long	0x1249
	.long	.LBB190
	.long	.Ldebug_ranges0+0x50
	.byte	0x1
	.word	0x3aa
	.uleb128 0x24
	.long	0x125b
	.uleb128 0x28
	.long	.Ldebug_ranges0+0x50
	.uleb128 0x2a
	.long	0x1267
	.long	.LLST25
	.uleb128 0x3c
	.long	0x1273
	.long	.Ldebug_ranges0+0x50
	.uleb128 0x2a
	.long	0x1274
	.long	.LLST26
	.uleb128 0x2a
	.long	0x1280
	.long	.LLST27
	.uleb128 0x2c
	.long	0x12e2
	.long	.LBB193
	.long	.LBE193
	.byte	0x1
	.word	0x3a5
	.uleb128 0x2d
	.long	0x12c3
	.long	.LBB195
	.long	.LBE195
	.byte	0x1
	.word	0x3a5
	.uleb128 0x25
	.long	0x12d0
	.long	.LLST28
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x34
	.long	0x122a
	.long	.LBB200
	.long	.LBE200
	.byte	0x3
	.byte	0x5e
	.long	0xce4
	.uleb128 0x24
	.long	0x123c
	.uleb128 0x2d
	.long	0x1249
	.long	.LBB201
	.long	.LBE201
	.byte	0x1
	.word	0x3a9
	.uleb128 0x24
	.long	0x125b
	.uleb128 0x3d
	.long	.LBB202
	.long	.LBE202
	.uleb128 0x2a
	.long	0x1267
	.long	.LLST29
	.uleb128 0x35
	.long	0x1273
	.long	.LBB203
	.long	.LBE203
	.uleb128 0x2a
	.long	0x1274
	.long	.LLST30
	.uleb128 0x2a
	.long	0x1280
	.long	.LLST31
	.uleb128 0x2c
	.long	0x12e2
	.long	.LBB204
	.long	.LBE204
	.byte	0x1
	.word	0x3a5
	.uleb128 0x2d
	.long	0x12c3
	.long	.LBB206
	.long	.LBE206
	.byte	0x1
	.word	0x3a5
	.uleb128 0x25
	.long	0x12d0
	.long	.LLST32
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x34
	.long	0x1249
	.long	.LBB211
	.long	.LBE211
	.byte	0x3
	.byte	0x68
	.long	0xd5a
	.uleb128 0x24
	.long	0x125b
	.uleb128 0x3d
	.long	.LBB212
	.long	.LBE212
	.uleb128 0x2a
	.long	0x1267
	.long	.LLST35
	.uleb128 0x35
	.long	0x1273
	.long	.LBB213
	.long	.LBE213
	.uleb128 0x2a
	.long	0x1274
	.long	.LLST36
	.uleb128 0x2a
	.long	0x1280
	.long	.LLST37
	.uleb128 0x2c
	.long	0x12e2
	.long	.LBB214
	.long	.LBE214
	.byte	0x1
	.word	0x3a5
	.uleb128 0x2d
	.long	0x12c3
	.long	.LBB216
	.long	.LBE216
	.byte	0x1
	.word	0x3a5
	.uleb128 0x25
	.long	0x12d0
	.long	.LLST38
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x34
	.long	0xfbd
	.long	.LBB218
	.long	.LBE218
	.byte	0x3
	.byte	0x6e
	.long	0xd77
	.uleb128 0x25
	.long	0xfca
	.long	.LLST39
	.byte	0
	.uleb128 0x34
	.long	0xfa4
	.long	.LBB220
	.long	.LBE220
	.byte	0x3
	.byte	0x78
	.long	0xd94
	.uleb128 0x25
	.long	0xfb1
	.long	.LLST40
	.byte	0
	.uleb128 0x34
	.long	0xfa4
	.long	.LBB222
	.long	.LBE222
	.byte	0x3
	.byte	0x7c
	.long	0xdb1
	.uleb128 0x25
	.long	0xfb1
	.long	.LLST41
	.byte	0
	.uleb128 0x3a
	.long	0x1139
	.long	.LBB225
	.long	.Ldebug_ranges0+0x68
	.byte	0x3
	.byte	0x81
	.long	0xe23
	.uleb128 0x24
	.long	0x114b
	.uleb128 0x28
	.long	.Ldebug_ranges0+0x68
	.uleb128 0x2a
	.long	0x1157
	.long	.LLST42
	.uleb128 0x35
	.long	0x1163
	.long	.LBB227
	.long	.LBE227
	.uleb128 0x2a
	.long	0x1164
	.long	.LLST43
	.uleb128 0x2a
	.long	0x1170
	.long	.LLST44
	.uleb128 0x2c
	.long	0x12e2
	.long	.LBB228
	.long	.LBE228
	.byte	0x1
	.word	0x3b9
	.uleb128 0x2d
	.long	0x12c3
	.long	.LBB230
	.long	.LBE230
	.byte	0x1
	.word	0x3b9
	.uleb128 0x25
	.long	0x12d0
	.long	.LLST45
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x34
	.long	0xf67
	.long	.LBB233
	.long	.LBE233
	.byte	0x3
	.byte	0x81
	.long	0xe3c
	.uleb128 0x24
	.long	0xf74
	.byte	0
	.uleb128 0x34
	.long	0xfbd
	.long	.LBB235
	.long	.LBE235
	.byte	0x3
	.byte	0x83
	.long	0xe59
	.uleb128 0x25
	.long	0xfca
	.long	.LLST46
	.byte	0
	.uleb128 0x31
	.long	.LVL92
	.long	0x1662
	.long	0xe75
	.uleb128 0x30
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
	.long	.LVL93
	.long	0x166f
	.uleb128 0x2f
	.long	.LVL100
	.long	0x167c
	.uleb128 0x30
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
	.uleb128 0x34
	.long	0x128e
	.long	.LBB167
	.long	.LBE167
	.byte	0x3
	.byte	0x56
	.long	0xefa
	.uleb128 0x24
	.long	0x129c
	.uleb128 0x35
	.long	0x12a8
	.long	.LBB168
	.long	.LBE168
	.uleb128 0x2a
	.long	0x12a9
	.long	.LLST14
	.uleb128 0x2a
	.long	0x12b5
	.long	.LLST15
	.uleb128 0x2c
	.long	0x12e2
	.long	.LBB169
	.long	.LBE169
	.byte	0x1
	.word	0x34c
	.uleb128 0x2d
	.long	0x12c3
	.long	.LBB171
	.long	.LBE171
	.byte	0x1
	.word	0x34c
	.uleb128 0x25
	.long	0x12d0
	.long	.LLST16
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x34
	.long	0x128e
	.long	.LBB173
	.long	.LBE173
	.byte	0x3
	.byte	0x57
	.long	0xf5d
	.uleb128 0x24
	.long	0x129c
	.uleb128 0x35
	.long	0x12a8
	.long	.LBB174
	.long	.LBE174
	.uleb128 0x2a
	.long	0x12a9
	.long	.LLST17
	.uleb128 0x2a
	.long	0x12b5
	.long	.LLST18
	.uleb128 0x2c
	.long	0x12e2
	.long	.LBB175
	.long	.LBE175
	.byte	0x1
	.word	0x34c
	.uleb128 0x2d
	.long	0x12c3
	.long	.LBB177
	.long	.LBE177
	.byte	0x1
	.word	0x34c
	.uleb128 0x25
	.long	0x12d0
	.long	.LLST19
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x32
	.long	.LVL49
	.long	0xa4c
	.byte	0
	.uleb128 0x3e
	.long	.LASF125
	.byte	0x5
	.byte	0x8c
	.byte	0x1
	.byte	0x3
	.long	0xf80
	.uleb128 0x3f
	.long	.LASF127
	.byte	0x5
	.byte	0x8c
	.long	0x263
	.byte	0
	.uleb128 0x3e
	.long	.LASF126
	.byte	0x5
	.byte	0x63
	.byte	0x1
	.byte	0x3
	.long	0xfa4
	.uleb128 0x3f
	.long	.LASF128
	.byte	0x5
	.byte	0x63
	.long	0x82
	.uleb128 0x3f
	.long	.LASF129
	.byte	0x5
	.byte	0x64
	.long	0x152
	.byte	0
	.uleb128 0x3e
	.long	.LASF130
	.byte	0x6
	.byte	0x4e
	.byte	0x1
	.byte	0x3
	.long	0xfbd
	.uleb128 0x3f
	.long	.LASF131
	.byte	0x6
	.byte	0x4e
	.long	0x3b
	.byte	0
	.uleb128 0x3e
	.long	.LASF132
	.byte	0x6
	.byte	0x49
	.byte	0x1
	.byte	0x3
	.long	0xfd6
	.uleb128 0x3f
	.long	.LASF131
	.byte	0x6
	.byte	0x49
	.long	0x3b
	.byte	0
	.uleb128 0x40
	.long	.LASF165
	.byte	0x6
	.byte	0x43
	.byte	0x1
	.byte	0x3
	.uleb128 0x41
	.long	.LASF133
	.byte	0x1
	.word	0x4bb
	.byte	0x1
	.byte	0x3
	.long	0x1006
	.uleb128 0x42
	.long	.LASF67
	.byte	0x1
	.word	0x4bb
	.long	0x100c
	.uleb128 0x42
	.long	.LASF134
	.byte	0x1
	.word	0x4bb
	.long	0x3b
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x48b
	.uleb128 0x4
	.long	0x1006
	.uleb128 0x41
	.long	.LASF135
	.byte	0x1
	.word	0x472
	.byte	0x1
	.byte	0x3
	.long	0x107a
	.uleb128 0x42
	.long	.LASF67
	.byte	0x1
	.word	0x472
	.long	0x100c
	.uleb128 0x42
	.long	.LASF134
	.byte	0x1
	.word	0x472
	.long	0x3b
	.uleb128 0x43
	.long	.LASF136
	.byte	0x1
	.word	0x473
	.long	0x30
	.uleb128 0x43
	.long	.LASF137
	.byte	0x1
	.word	0x474
	.long	0x77
	.uleb128 0x44
	.long	0x106d
	.uleb128 0x43
	.long	.LASF138
	.byte	0x1
	.word	0x488
	.long	0x30
	.uleb128 0x43
	.long	.LASF139
	.byte	0x1
	.word	0x488
	.long	0x30
	.byte	0
	.uleb128 0x45
	.uleb128 0x46
	.string	"i"
	.byte	0x1
	.word	0x49f
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x47
	.long	.LASF144
	.byte	0x1
	.word	0x463
	.byte	0x1
	.long	0x30
	.byte	0x3
	.long	0x10b1
	.uleb128 0x42
	.long	.LASF140
	.byte	0x1
	.word	0x463
	.long	0x77
	.uleb128 0x42
	.long	.LASF141
	.byte	0x1
	.word	0x463
	.long	0x30
	.uleb128 0x42
	.long	.LASF136
	.byte	0x1
	.word	0x463
	.long	0x485
	.byte	0
	.uleb128 0x41
	.long	.LASF142
	.byte	0x1
	.word	0x3d8
	.byte	0x1
	.byte	0x3
	.long	0x10f4
	.uleb128 0x42
	.long	.LASF67
	.byte	0x1
	.word	0x3d8
	.long	0x100c
	.uleb128 0x42
	.long	.LASF134
	.byte	0x1
	.word	0x3d8
	.long	0x3b
	.uleb128 0x44
	.long	0x10e7
	.uleb128 0x46
	.string	"i"
	.byte	0x1
	.word	0x41e
	.long	0x30
	.byte	0
	.uleb128 0x45
	.uleb128 0x46
	.string	"i"
	.byte	0x1
	.word	0x44a
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x41
	.long	.LASF143
	.byte	0x1
	.word	0x3bf
	.byte	0x1
	.byte	0x3
	.long	0x1133
	.uleb128 0x42
	.long	.LASF67
	.byte	0x1
	.word	0x3bf
	.long	0x1133
	.uleb128 0x46
	.string	"i"
	.byte	0x1
	.word	0x3c0
	.long	0x30
	.uleb128 0x45
	.uleb128 0x43
	.long	.LASF138
	.byte	0x1
	.word	0x3d3
	.long	0x30
	.uleb128 0x43
	.long	.LASF139
	.byte	0x1
	.word	0x3d3
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x497
	.uleb128 0x47
	.long	.LASF145
	.byte	0x1
	.word	0x3b4
	.byte	0x1
	.long	0x30
	.byte	0x3
	.long	0x117e
	.uleb128 0x42
	.long	.LASF67
	.byte	0x1
	.word	0x3b4
	.long	0x100c
	.uleb128 0x43
	.long	.LASF134
	.byte	0x1
	.word	0x3b6
	.long	0x30
	.uleb128 0x45
	.uleb128 0x43
	.long	.LASF138
	.byte	0x1
	.word	0x3b9
	.long	0x30
	.uleb128 0x43
	.long	.LASF139
	.byte	0x1
	.word	0x3b9
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x48
	.long	.LASF166
	.byte	0x1
	.word	0x3ac
	.byte	0x1
	.long	.LFB76
	.long	.LFE76
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0x120b
	.uleb128 0x49
	.long	.LASF67
	.byte	0x1
	.word	0x3ac
	.long	0x100c
	.long	.LLST0
	.uleb128 0x4a
	.long	.LASF134
	.byte	0x1
	.word	0x3ac
	.long	0x3b
	.byte	0x1
	.byte	0x66
	.uleb128 0x3d
	.long	.LBB64
	.long	.LBE64
	.uleb128 0x4b
	.long	.LASF138
	.byte	0x1
	.word	0x3b1
	.long	0x30
	.long	.LLST1
	.uleb128 0x4b
	.long	.LASF139
	.byte	0x1
	.word	0x3b1
	.long	0x30
	.long	.LLST2
	.uleb128 0x2c
	.long	0x12e2
	.long	.LBB65
	.long	.LBE65
	.byte	0x1
	.word	0x3b1
	.uleb128 0x2d
	.long	0x12c3
	.long	.LBB67
	.long	.LBE67
	.byte	0x1
	.word	0x3b1
	.uleb128 0x25
	.long	0x12d0
	.long	.LLST3
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x47
	.long	.LASF146
	.byte	0x1
	.word	0x3aa
	.byte	0x1
	.long	0x146
	.byte	0x3
	.long	0x122a
	.uleb128 0x42
	.long	.LASF67
	.byte	0x1
	.word	0x3aa
	.long	0x100c
	.byte	0
	.uleb128 0x47
	.long	.LASF147
	.byte	0x1
	.word	0x3a9
	.byte	0x1
	.long	0x146
	.byte	0x3
	.long	0x1249
	.uleb128 0x42
	.long	.LASF67
	.byte	0x1
	.word	0x3a9
	.long	0x100c
	.byte	0
	.uleb128 0x47
	.long	.LASF148
	.byte	0x1
	.word	0x3a2
	.byte	0x1
	.long	0x30
	.byte	0x3
	.long	0x128e
	.uleb128 0x42
	.long	.LASF67
	.byte	0x1
	.word	0x3a2
	.long	0x100c
	.uleb128 0x43
	.long	.LASF68
	.byte	0x1
	.word	0x3a4
	.long	0x30
	.uleb128 0x45
	.uleb128 0x43
	.long	.LASF138
	.byte	0x1
	.word	0x3a5
	.long	0x30
	.uleb128 0x43
	.long	.LASF139
	.byte	0x1
	.word	0x3a5
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x41
	.long	.LASF149
	.byte	0x1
	.word	0x34a
	.byte	0x1
	.byte	0x3
	.long	0x12c3
	.uleb128 0x42
	.long	.LASF67
	.byte	0x1
	.word	0x34a
	.long	0x100c
	.uleb128 0x45
	.uleb128 0x43
	.long	.LASF138
	.byte	0x1
	.word	0x34c
	.long	0x30
	.uleb128 0x43
	.long	.LASF139
	.byte	0x1
	.word	0x34c
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x3e
	.long	.LASF150
	.byte	0x2
	.byte	0x44
	.byte	0x1
	.byte	0x3
	.long	0x12dc
	.uleb128 0x4c
	.string	"__s"
	.byte	0x2
	.byte	0x44
	.long	0x12dc
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x3b
	.uleb128 0x4d
	.long	.LASF167
	.byte	0x2
	.byte	0x30
	.byte	0x1
	.long	0x30
	.byte	0x3
	.uleb128 0x41
	.long	.LASF151
	.byte	0x4
	.word	0x1ec
	.byte	0x1
	.byte	0x3
	.long	0x131e
	.uleb128 0x44
	.long	0x130f
	.uleb128 0x43
	.long	.LASF152
	.byte	0x4
	.word	0x1f0
	.long	0x30
	.byte	0
	.uleb128 0x45
	.uleb128 0x43
	.long	.LASF152
	.byte	0x4
	.word	0x202
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x4e
	.long	0x10b1
	.long	.LFB107
	.long	.LFE107
	.long	.LLST4
	.byte	0x1
	.long	0x162c
	.uleb128 0x25
	.long	0x10cb
	.long	.LLST5
	.uleb128 0x27
	.long	0x10bf
	.byte	0x6
	.byte	0x3
	.long	USBtoUSART_Buffer
	.byte	0x9f
	.uleb128 0x2b
	.long	0x10d7
	.long	.LBB78
	.long	.LBE78
	.long	0x137c
	.uleb128 0x2a
	.long	0x10dc
	.long	.LLST6
	.uleb128 0x2f
	.long	.LVL19
	.long	0x117e
	.uleb128 0x30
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
	.uleb128 0x4f
	.long	0x10f4
	.long	.LBB79
	.long	.LBE79
	.byte	0x1
	.word	0x446
	.long	0x1540
	.uleb128 0x24
	.long	0x1102
	.uleb128 0x3d
	.long	.LBB80
	.long	.LBE80
	.uleb128 0x2a
	.long	0x110e
	.long	.LLST7
	.uleb128 0x2b
	.long	0x1118
	.long	.LBB81
	.long	.LBE81
	.long	0x13f5
	.uleb128 0x2a
	.long	0x1119
	.long	.LLST8
	.uleb128 0x2a
	.long	0x1125
	.long	.LLST9
	.uleb128 0x2c
	.long	0x12e2
	.long	.LBB82
	.long	.LBE82
	.byte	0x1
	.word	0x3d3
	.uleb128 0x2d
	.long	0x12c3
	.long	.LBB84
	.long	.LBE84
	.byte	0x1
	.word	0x3d3
	.uleb128 0x25
	.long	0x12d0
	.long	.LLST10
	.byte	0
	.byte	0
	.uleb128 0x31
	.long	.LVL25
	.long	0x117e
	.long	0x1417
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x8
	.byte	0x55
	.byte	0
	.uleb128 0x31
	.long	.LVL26
	.long	0x117e
	.long	0x1439
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x9
	.byte	0xc0
	.byte	0
	.uleb128 0x31
	.long	.LVL27
	.long	0x117e
	.long	0x145b
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x8
	.byte	0x3e
	.byte	0
	.uleb128 0x31
	.long	.LVL28
	.long	0x117e
	.long	0x147d
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x8
	.byte	0x20
	.byte	0
	.uleb128 0x31
	.long	.LVL29
	.long	0x117e
	.long	0x149f
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x8
	.byte	0x64
	.byte	0
	.uleb128 0x31
	.long	.LVL30
	.long	0x117e
	.long	0x14c0
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x1
	.byte	0x30
	.byte	0
	.uleb128 0x31
	.long	.LVL31
	.long	0x117e
	.long	0x14e2
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x8
	.byte	0x24
	.byte	0
	.uleb128 0x31
	.long	.LVL32
	.long	0x117e
	.long	0x1504
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x8
	.byte	0x46
	.byte	0
	.uleb128 0x31
	.long	.LVL35
	.long	0x117e
	.long	0x1520
	.uleb128 0x30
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
	.uleb128 0x2f
	.long	.LVL36
	.long	0x117e
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x8
	.byte	0x20
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x2e
	.long	0x10e7
	.long	.Ldebug_ranges0+0
	.long	0x156f
	.uleb128 0x2a
	.long	0x10e8
	.long	.LLST11
	.uleb128 0x2f
	.long	.LVL44
	.long	0x117e
	.uleb128 0x30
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
	.uleb128 0x50
	.long	.LVL10
	.byte	0x1
	.long	0x117e
	.long	0x158c
	.uleb128 0x30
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
	.uleb128 0x31
	.long	.LVL12
	.long	0x117e
	.long	0x15ad
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x1
	.byte	0x3c
	.byte	0
	.uleb128 0x31
	.long	.LVL13
	.long	0x117e
	.long	0x15cf
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x9
	.byte	0x94
	.byte	0
	.uleb128 0x31
	.long	.LVL14
	.long	0x117e
	.long	0x15f1
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x9
	.byte	0xc0
	.byte	0
	.uleb128 0x31
	.long	.LVL15
	.long	0x117e
	.long	0x1613
	.uleb128 0x30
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
	.uleb128 0x30
	.byte	0x1
	.byte	0x66
	.byte	0x2
	.byte	0x8
	.byte	0x3e
	.byte	0
	.uleb128 0x2f
	.long	.LVL21
	.long	0x117e
	.uleb128 0x30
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
	.uleb128 0x51
	.byte	0x1
	.byte	0x1
	.long	.LASF153
	.long	.LASF153
	.byte	0xe
	.byte	0xa5
	.uleb128 0x51
	.byte	0x1
	.byte	0x1
	.long	.LASF154
	.long	.LASF154
	.byte	0xe
	.byte	0x9e
	.uleb128 0x52
	.byte	0x1
	.byte	0x1
	.long	.LASF155
	.long	.LASF155
	.byte	0xf
	.word	0x123
	.uleb128 0x52
	.byte	0x1
	.byte	0x1
	.long	.LASF156
	.long	.LASF156
	.byte	0xe
	.word	0x106
	.uleb128 0x51
	.byte	0x1
	.byte	0x1
	.long	.LASF157
	.long	.LASF157
	.byte	0xe
	.byte	0xac
	.uleb128 0x51
	.byte	0x1
	.byte	0x1
	.long	.LASF158
	.long	.LASF158
	.byte	0xa
	.byte	0xb2
	.uleb128 0x51
	.byte	0x1
	.byte	0x1
	.long	.LASF159
	.long	.LASF159
	.byte	0xe
	.byte	0xe9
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
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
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
	.uleb128 0x7
	.uleb128 0x4
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3e
	.uleb128 0xb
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
	.uleb128 0x8
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x9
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
	.uleb128 0xa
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
	.uleb128 0xb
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
	.uleb128 0x3c
	.uleb128 0xc
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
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
	.uleb128 0xe
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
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
	.uleb128 0xf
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
	.uleb128 0x10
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
	.uleb128 0x11
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x15
	.byte	0x1
	.uleb128 0x27
	.uleb128 0xc
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x21
	.byte	0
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
	.uleb128 0x3f
	.uleb128 0xc
	.uleb128 0x3c
	.uleb128 0xc
	.byte	0
	.byte	0
	.uleb128 0x17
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
	.uleb128 0x18
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x19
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
	.uleb128 0x1a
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
	.uleb128 0x1b
	.uleb128 0x4
	.byte	0x1
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1c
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
	.uleb128 0x1c
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x1d
	.uleb128 0x34
	.byte	0
	.uleb128 0x47
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x2
	.uleb128 0xa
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
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0xc
	.uleb128 0x2
	.uleb128 0xa
	.byte	0
	.byte	0
	.uleb128 0x1f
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
	.uleb128 0x20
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
	.uleb128 0x21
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
	.uleb128 0x22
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
	.uleb128 0x23
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x55
	.uleb128 0x6
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x24
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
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
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x55
	.uleb128 0x6
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0x5
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x27
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0xa
	.byte	0
	.byte	0
	.uleb128 0x28
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x6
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
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2c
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
	.uleb128 0x2d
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
	.uleb128 0x2e
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x55
	.uleb128 0x6
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2f
	.uleb128 0x4109
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x30
	.uleb128 0x410a
	.byte	0
	.uleb128 0x2
	.uleb128 0xa
	.uleb128 0x2111
	.uleb128 0xa
	.byte	0
	.byte	0
	.uleb128 0x31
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
	.uleb128 0x34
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
	.uleb128 0x35
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.byte	0
	.byte	0
	.uleb128 0x36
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
	.uleb128 0x37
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
	.uleb128 0x38
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x6
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x39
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
	.uleb128 0x3a
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x55
	.uleb128 0x6
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3b
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x55
	.uleb128 0x6
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x3c
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x55
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x3d
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.byte	0
	.byte	0
	.uleb128 0x3e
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
	.uleb128 0x3f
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
	.uleb128 0x40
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
	.uleb128 0x41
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
	.uleb128 0x42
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
	.uleb128 0x43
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
	.uleb128 0x44
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x45
	.uleb128 0xb
	.byte	0x1
	.byte	0
	.byte	0
	.uleb128 0x46
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x47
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
	.uleb128 0x48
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
	.uleb128 0x49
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
	.uleb128 0x4a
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
	.uleb128 0x4b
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
	.uleb128 0x4c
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
	.uleb128 0x4d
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
	.uleb128 0x4e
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
	.uleb128 0x4f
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
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x50
	.uleb128 0x4109
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x2115
	.uleb128 0xc
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x51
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
	.uleb128 0x52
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
	.byte	0
	.section	.debug_loc,"",@progbits
.Ldebug_loc0:
.LLST62:
	.long	.LVL148
	.long	.LVL149
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.long	.LVL149
	.long	.LFE101
	.word	0x6
	.byte	0x6e
	.byte	0x93
	.uleb128 0x1
	.byte	0x6f
	.byte	0x93
	.uleb128 0x1
	.long	0
	.long	0
.LLST63:
	.long	.LVL148
	.long	.LVL149
	.word	0x7
	.byte	0x88
	.sleb128 13
	.byte	0x94
	.byte	0x1
	.byte	0x31
	.byte	0x1a
	.byte	0x9f
	.long	.LVL149
	.long	.LFE101
	.word	0x5
	.byte	0x88
	.sleb128 0
	.byte	0x31
	.byte	0x1a
	.byte	0x9f
	.long	0
	.long	0
.LLST50:
	.long	.LFB100
	.long	.LCFI7
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.long	.LCFI7
	.long	.LCFI8
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 3
	.long	.LCFI8
	.long	.LCFI9
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 4
	.long	.LCFI9
	.long	.LCFI10
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 5
	.long	.LCFI10
	.long	.LCFI11
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 6
	.long	.LCFI11
	.long	.LCFI12
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 7
	.long	.LCFI12
	.long	.LCFI13
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 8
	.long	.LCFI13
	.long	.LCFI14
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 9
	.long	.LCFI14
	.long	.LCFI15
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 10
	.long	.LCFI15
	.long	.LCFI16
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 11
	.long	.LCFI16
	.long	.LCFI17
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 12
	.long	.LCFI17
	.long	.LCFI18
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 13
	.long	.LCFI18
	.long	.LCFI19
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 14
	.long	.LCFI19
	.long	.LCFI20
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 15
	.long	.LCFI20
	.long	.LCFI21
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 16
	.long	.LCFI21
	.long	.LCFI22
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 17
	.long	.LCFI22
	.long	.LCFI23
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 18
	.long	.LCFI23
	.long	.LCFI24
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 19
	.long	.LCFI24
	.long	.LFE100
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 20
	.long	0
	.long	0
.LLST51:
	.long	.LVL116
	.long	.LVL118-1
	.word	0x1
	.byte	0x68
	.long	.LVL119
	.long	.LVL120
	.word	0x1
	.byte	0x68
	.long	.LVL122
	.long	.LVL123
	.word	0x1
	.byte	0x68
	.long	.LVL124
	.long	.LVL125
	.word	0x1
	.byte	0x68
	.long	.LVL127
	.long	.LVL128
	.word	0x1
	.byte	0x68
	.long	.LVL128
	.long	.LVL129-1
	.word	0x1
	.byte	0x66
	.long	.LVL130
	.long	.LVL133
	.word	0x1
	.byte	0x68
	.long	.LVL143
	.long	.LVL145
	.word	0x1
	.byte	0x68
	.long	.LVL147
	.long	.LFE100
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST52:
	.long	.LVL117
	.long	.LVL118-1
	.word	0x1
	.byte	0x68
	.long	.LVL119
	.long	.LVL120
	.word	0x1
	.byte	0x68
	.long	.LVL122
	.long	.LVL123
	.word	0x1
	.byte	0x68
	.long	.LVL124
	.long	.LVL125
	.word	0x1
	.byte	0x68
	.long	.LVL127
	.long	.LVL128
	.word	0x1
	.byte	0x68
	.long	.LVL128
	.long	.LVL129-1
	.word	0x1
	.byte	0x66
	.long	.LVL130
	.long	.LVL133
	.word	0x1
	.byte	0x68
	.long	.LVL143
	.long	.LVL145
	.word	0x1
	.byte	0x68
	.long	.LVL147
	.long	.LFE100
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST53:
	.long	.LVL119
	.long	.LVL120
	.word	0x1
	.byte	0x68
	.long	.LVL122
	.long	.LVL123
	.word	0x1
	.byte	0x68
	.long	.LVL124
	.long	.LVL125
	.word	0x1
	.byte	0x68
	.long	.LVL127
	.long	.LVL128
	.word	0x1
	.byte	0x68
	.long	.LVL128
	.long	.LVL129-1
	.word	0x1
	.byte	0x66
	.long	.LVL130
	.long	.LVL133
	.word	0x1
	.byte	0x68
	.long	.LVL143
	.long	.LVL145
	.word	0x1
	.byte	0x68
	.long	.LVL147
	.long	.LFE100
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST54:
	.long	.LVL143
	.long	.LVL146-1
	.word	0x15
	.byte	0x3
	.long	PendingReadAddr
	.byte	0x94
	.byte	0x2
	.byte	0xa
	.word	0xffff
	.byte	0x1a
	.byte	0x31
	.byte	0x24
	.byte	0x8c
	.sleb128 0
	.byte	0xa
	.word	0xffff
	.byte	0x1a
	.byte	0x22
	.byte	0x9f
	.long	.LVL147
	.long	.LFE100
	.word	0x15
	.byte	0x3
	.long	PendingReadAddr
	.byte	0x94
	.byte	0x2
	.byte	0xa
	.word	0xffff
	.byte	0x1a
	.byte	0x31
	.byte	0x24
	.byte	0x8c
	.sleb128 0
	.byte	0xa
	.word	0xffff
	.byte	0x1a
	.byte	0x22
	.byte	0x9f
	.long	0
	.long	0
.LLST55:
	.long	.LVL131
	.long	.LVL135
	.word	0x1
	.byte	0x69
	.long	0
	.long	0
.LLST56:
	.long	.LVL132
	.long	.LVL134
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL134
	.long	.LVL143
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST57:
	.long	.LVL134
	.long	.LVL143
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2058
	.sleb128 0
	.long	0
	.long	0
.LLST58:
	.long	.LVL140
	.long	.LVL143
	.word	0x1
	.byte	0x6c
	.long	0
	.long	0
.LLST59:
	.long	.LVL143
	.long	.LVL144
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2027
	.sleb128 0
	.long	.LVL147
	.long	.LFE100
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2027
	.sleb128 0
	.long	0
	.long	0
.LLST60:
	.long	.LVL143
	.long	.LVL144
	.word	0x5
	.byte	0x3
	.long	PendingReadMemtype
	.long	.LVL147
	.long	.LFE100
	.word	0x5
	.byte	0x3
	.long	PendingReadMemtype
	.long	0
	.long	0
.LLST61:
	.long	.LVL143
	.long	.LVL144
	.word	0x15
	.byte	0x3
	.long	PendingReadAddr
	.byte	0x94
	.byte	0x2
	.byte	0xa
	.word	0xffff
	.byte	0x1a
	.byte	0x31
	.byte	0x24
	.byte	0x8c
	.sleb128 0
	.byte	0xa
	.word	0xffff
	.byte	0x1a
	.byte	0x22
	.byte	0x9f
	.long	.LVL147
	.long	.LFE100
	.word	0x15
	.byte	0x3
	.long	PendingReadAddr
	.byte	0x94
	.byte	0x2
	.byte	0xa
	.word	0xffff
	.byte	0x1a
	.byte	0x31
	.byte	0x24
	.byte	0x8c
	.sleb128 0
	.byte	0xa
	.word	0xffff
	.byte	0x1a
	.byte	0x22
	.byte	0x9f
	.long	0
	.long	0
.LLST47:
	.long	.LFB99
	.long	.LCFI4
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.long	.LCFI4
	.long	.LCFI5
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 3
	.long	.LCFI5
	.long	.LCFI6
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 4
	.long	.LCFI6
	.long	.LFE99
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 5
	.long	0
	.long	0
.LLST48:
	.long	.LVL105
	.long	.LVL107
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.long	.LVL107
	.long	.LVL112
	.word	0x6
	.byte	0x60
	.byte	0x93
	.uleb128 0x1
	.byte	0x61
	.byte	0x93
	.uleb128 0x1
	.long	.LVL112
	.long	.LVL113
	.word	0x6
	.byte	0x6e
	.byte	0x93
	.uleb128 0x1
	.byte	0x6f
	.byte	0x93
	.uleb128 0x1
	.long	.LVL113
	.long	.LFE99
	.word	0x6
	.byte	0x60
	.byte	0x93
	.uleb128 0x1
	.byte	0x61
	.byte	0x93
	.uleb128 0x1
	.long	0
	.long	0
.LLST49:
	.long	.LVL106
	.long	.LVL108
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	.LVL108
	.long	.LVL111
	.word	0x1
	.byte	0x6c
	.long	.LVL113
	.long	.LFE99
	.word	0x1
	.byte	0x6c
	.long	0
	.long	0
.LLST12:
	.long	.LVL46
	.long	.LVL47
	.word	0x4
	.byte	0xa
	.word	0x2580
	.byte	0x9f
	.long	0
	.long	0
.LLST13:
	.long	.LVL46
	.long	.LVL47
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST20:
	.long	.LVL73
	.long	.LVL78
	.word	0x1
	.byte	0x5f
	.long	.LVL94
	.long	.LVL102
	.word	0x1
	.byte	0x5f
	.long	0
	.long	0
.LLST33:
	.long	.LVL64
	.long	.LVL66-1
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.long	0
	.long	0
.LLST34:
	.long	.LVL65
	.long	.LVL66-1
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST21:
	.long	.LVL95
	.long	.LVL99
	.word	0x1
	.byte	0x66
	.long	.LVL101
	.long	.LVL102
	.word	0x1
	.byte	0x66
	.long	0
	.long	0
.LLST22:
	.long	.LVL96
	.long	.LVL99
	.word	0x1
	.byte	0x69
	.long	0
	.long	0
.LLST23:
	.long	.LVL97
	.long	.LVL98
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL98
	.long	.LVL101
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST24:
	.long	.LVL98
	.long	.LVL101
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2965
	.sleb128 0
	.long	0
	.long	0
.LLST25:
	.long	.LVL81
	.long	.LVL82
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST26:
	.long	.LVL79
	.long	.LVL82
	.word	0x1
	.byte	0x69
	.long	0
	.long	0
.LLST27:
	.long	.LVL80
	.long	.LVL81
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL81
	.long	.LVL94
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	.LVL102
	.long	.LFE95
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST28:
	.long	.LVL81
	.long	.LVL87
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3096
	.sleb128 0
	.long	.LVL87
	.long	.LVL91
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3556
	.sleb128 0
	.long	.LVL102
	.long	.LFE95
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3096
	.sleb128 0
	.long	0
	.long	0
.LLST29:
	.long	.LVL62
	.long	.LVL63
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST30:
	.long	.LVL60
	.long	.LVL63
	.word	0x1
	.byte	0x69
	.long	0
	.long	0
.LLST31:
	.long	.LVL61
	.long	.LVL62
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL62
	.long	.LFE95
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST32:
	.long	.LVL62
	.long	.LVL69
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3236
	.sleb128 0
	.long	.LVL69
	.long	.LVL73
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3355
	.sleb128 0
	.long	.LVL81
	.long	.LVL87
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3096
	.sleb128 0
	.long	.LVL87
	.long	.LVL91
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3556
	.sleb128 0
	.long	.LVL98
	.long	.LVL101
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2965
	.sleb128 0
	.long	.LVL102
	.long	.LFE95
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3096
	.sleb128 0
	.long	0
	.long	0
.LLST35:
	.long	.LVL69
	.long	.LVL70
	.word	0x1
	.byte	0x5f
	.long	0
	.long	0
.LLST36:
	.long	.LVL67
	.long	.LVL70
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST37:
	.long	.LVL68
	.long	.LVL69
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL69
	.long	.LFE95
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST38:
	.long	.LVL69
	.long	.LVL73
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3355
	.sleb128 0
	.long	.LVL81
	.long	.LVL87
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3096
	.sleb128 0
	.long	.LVL87
	.long	.LVL91
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3556
	.sleb128 0
	.long	.LVL98
	.long	.LVL101
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2965
	.sleb128 0
	.long	.LVL102
	.long	.LFE95
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3096
	.sleb128 0
	.long	0
	.long	0
.LLST39:
	.long	.LVL71
	.long	.LVL72
	.word	0x3
	.byte	0x8
	.byte	0x20
	.byte	0x9f
	.long	0
	.long	0
.LLST40:
	.long	.LVL75
	.long	.LVL76
	.word	0x3
	.byte	0x8
	.byte	0x20
	.byte	0x9f
	.long	0
	.long	0
.LLST41:
	.long	.LVL77
	.long	.LVL78
	.word	0x2
	.byte	0x40
	.byte	0x9f
	.long	0
	.long	0
.LLST42:
	.long	.LVL84
	.long	.LVL88
	.word	0x1
	.byte	0x69
	.long	.LVL102
	.long	.LFE95
	.word	0x1
	.byte	0x69
	.long	0
	.long	0
.LLST43:
	.long	.LVL85
	.long	.LVL88
	.word	0x1
	.byte	0x62
	.long	0
	.long	0
.LLST44:
	.long	.LVL86
	.long	.LVL87
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL87
	.long	.LVL91
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST45:
	.long	.LVL87
	.long	.LVL91
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3556
	.sleb128 0
	.long	0
	.long	0
.LLST46:
	.long	.LVL89
	.long	.LVL90
	.word	0x2
	.byte	0x40
	.byte	0x9f
	.long	0
	.long	0
.LLST14:
	.long	.LVL51
	.long	.LVL54
	.word	0x1
	.byte	0x62
	.long	0
	.long	0
.LLST15:
	.long	.LVL52
	.long	.LVL53
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL53
	.long	.LFE95
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST16:
	.long	.LVL53
	.long	.LVL57
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3772
	.sleb128 0
	.long	.LVL57
	.long	.LVL59
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3871
	.sleb128 0
	.long	.LVL62
	.long	.LVL69
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3236
	.sleb128 0
	.long	.LVL69
	.long	.LVL73
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3355
	.sleb128 0
	.long	.LVL81
	.long	.LVL87
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3096
	.sleb128 0
	.long	.LVL87
	.long	.LVL91
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3556
	.sleb128 0
	.long	.LVL98
	.long	.LVL101
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2965
	.sleb128 0
	.long	.LVL102
	.long	.LFE95
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3096
	.sleb128 0
	.long	0
	.long	0
.LLST17:
	.long	.LVL55
	.long	.LVL58
	.word	0x1
	.byte	0x62
	.long	0
	.long	0
.LLST18:
	.long	.LVL56
	.long	.LVL57
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL57
	.long	.LFE95
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST19:
	.long	.LVL57
	.long	.LVL59
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3871
	.sleb128 0
	.long	.LVL62
	.long	.LVL69
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3236
	.sleb128 0
	.long	.LVL69
	.long	.LVL73
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3355
	.sleb128 0
	.long	.LVL81
	.long	.LVL87
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3096
	.sleb128 0
	.long	.LVL87
	.long	.LVL91
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3556
	.sleb128 0
	.long	.LVL98
	.long	.LVL101
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2965
	.sleb128 0
	.long	.LVL102
	.long	.LFE95
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3096
	.sleb128 0
	.long	0
	.long	0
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
	.long	.LVL6
	.word	0x4
	.byte	0x8e
	.sleb128 -132
	.byte	0x9f
	.long	.LVL6
	.long	.LFE76
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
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
	.long	.LVL6
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST3:
	.long	.LVL4
	.long	.LVL6
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+4543
	.sleb128 0
	.long	0
	.long	0
.LLST4:
	.long	.LFB107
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
	.long	.LFE107
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 6
	.long	0
	.long	0
.LLST5:
	.long	.LVL7
	.long	.LVL9
	.word	0x1
	.byte	0x68
	.long	.LVL9
	.long	.LVL10-1
	.word	0x1
	.byte	0x66
	.long	.LVL10-1
	.long	.LVL10
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	.LVL10
	.long	.LVL11
	.word	0x1
	.byte	0x66
	.long	.LVL11
	.long	.LVL12-1
	.word	0x2
	.byte	0x8e
	.sleb128 0
	.long	.LVL12-1
	.long	.LVL16
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	.LVL16
	.long	.LVL17
	.word	0x1
	.byte	0x66
	.long	.LVL17
	.long	.LVL20
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	.LVL20
	.long	.LVL21-1
	.word	0x1
	.byte	0x66
	.long	.LVL21-1
	.long	.LVL22
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	.LVL22
	.long	.LVL24
	.word	0x1
	.byte	0x66
	.long	.LVL24
	.long	.LVL25-1
	.word	0x2
	.byte	0x8e
	.sleb128 0
	.long	.LVL25-1
	.long	.LVL41
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	.LVL41
	.long	.LVL43
	.word	0x1
	.byte	0x66
	.long	.LVL43
	.long	.LFE107
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	0
	.long	0
.LLST6:
	.long	.LVL17
	.long	.LVL18
	.word	0x9
	.byte	0x8c
	.sleb128 0
	.byte	0x3
	.long	heldBytes
	.byte	0x1c
	.byte	0x9f
	.long	.LVL18
	.long	.LVL19
	.word	0xb
	.byte	0x8c
	.sleb128 0
	.byte	0x3
	.long	heldBytes
	.byte	0x1c
	.byte	0x31
	.byte	0x1c
	.byte	0x9f
	.long	.LVL19
	.long	.LVL20
	.word	0x9
	.byte	0x8c
	.sleb128 0
	.byte	0x3
	.long	heldBytes
	.byte	0x1c
	.byte	0x9f
	.long	0
	.long	0
.LLST7:
	.long	.LVL32
	.long	.LVL33
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	.LVL33
	.long	.LVL34
	.word	0x9
	.byte	0x8c
	.sleb128 0
	.byte	0x3
	.long	injectData
	.byte	0x1c
	.byte	0x9f
	.long	.LVL34
	.long	.LVL35
	.word	0xb
	.byte	0x8c
	.sleb128 0
	.byte	0x3
	.long	injectData
	.byte	0x1c
	.byte	0x31
	.byte	0x1c
	.byte	0x9f
	.long	.LVL35
	.long	.LVL41
	.word	0x9
	.byte	0x8c
	.sleb128 0
	.byte	0x3
	.long	injectData
	.byte	0x1c
	.byte	0x9f
	.long	0
	.long	0
.LLST8:
	.long	.LVL37
	.long	.LVL40
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST9:
	.long	.LVL38
	.long	.LVL39
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL39
	.long	.LVL41
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST10:
	.long	.LVL39
	.long	.LVL41
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+5048
	.sleb128 0
	.long	0
	.long	0
.LLST11:
	.long	.LVL42
	.long	.LVL43
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	.LVL43
	.long	.LFE107
	.word	0x1
	.byte	0x6c
	.long	0
	.long	0
	.section	.debug_aranges,"",@progbits
	.long	0x5c
	.word	0x2
	.long	.Ldebug_info0
	.byte	0x4
	.byte	0
	.word	0
	.word	0
	.long	.LFB76
	.long	.LFE76-.LFB76
	.long	.LFB107
	.long	.LFE107-.LFB107
	.long	.LFB96
	.long	.LFE96-.LFB96
	.long	.LFB95
	.long	.LFE95-.LFB95
	.long	.LFB97
	.long	.LFE97-.LFB97
	.long	.LFB98
	.long	.LFE98-.LFB98
	.long	.LFB99
	.long	.LFE99-.LFB99
	.long	.LFB100
	.long	.LFE100-.LFB100
	.long	.LFB101
	.long	.LFE101-.LFB101
	.long	0
	.long	0
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.long	.LBB86
	.long	.LBE86
	.long	.LBB87
	.long	.LBE87
	.long	0
	.long	0
	.long	.LBB179
	.long	.LBE179
	.long	.LBB240
	.long	.LBE240
	.long	0
	.long	0
	.long	.LBB180
	.long	.LBE180
	.long	.LBB237
	.long	.LBE237
	.long	.LBB238
	.long	.LBE238
	.long	0
	.long	0
	.long	.LBB189
	.long	.LBE189
	.long	.LBB224
	.long	.LBE224
	.long	0
	.long	0
	.long	.LBB225
	.long	.LBE225
	.long	.LBB239
	.long	.LBE239
	.long	0
	.long	0
	.long	.LBB253
	.long	.LBE253
	.long	.LBB274
	.long	.LBE274
	.long	.LBB275
	.long	.LBE275
	.long	0
	.long	0
	.long	.LBB255
	.long	.LBE255
	.long	.LBB271
	.long	.LBE271
	.long	0
	.long	0
	.long	.LBB256
	.long	.LBE256
	.long	.LBB270
	.long	.LBE270
	.long	0
	.long	0
	.long	.LBB262
	.long	.LBE262
	.long	.LBB263
	.long	.LBE263
	.long	0
	.long	0
	.long	.LBB264
	.long	.LBE264
	.long	.LBB268
	.long	.LBE268
	.long	.LBB269
	.long	.LBE269
	.long	0
	.long	0
	.long	.LFB76
	.long	.LFE76
	.long	.LFB107
	.long	.LFE107
	.long	.LFB96
	.long	.LFE96
	.long	.LFB95
	.long	.LFE95
	.long	.LFB97
	.long	.LFE97
	.long	.LFB98
	.long	.LFE98
	.long	.LFB99
	.long	.LFE99
	.long	.LFB100
	.long	.LFE100
	.long	.LFB101
	.long	.LFE101
	.long	0
	.long	0
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF20:
	.string	"wIndex"
.LASF104:
	.string	"RESP_SWALLOW_FRAME"
.LASF128:
	.string	"BaudRate"
.LASF157:
	.string	"CDC_Device_USBTask"
.LASF113:
	.string	"VirtualSerial_CDC_Interface"
.LASF63:
	.string	"LineEncoding"
.LASF122:
	.string	"EVENT_USB_Device_ConfigurationChanged"
.LASF39:
	.string	"CDC_PARITY_Space"
.LASF41:
	.string	"flags"
.LASF15:
	.string	"DEVICE_STATE_Configured"
.LASF72:
	.string	"USBtoUSART_Buffer"
.LASF5:
	.string	"unsigned int"
.LASF58:
	.string	"BaudRateBPS"
.LASF17:
	.string	"bmRequestType"
.LASF165:
	.string	"LEDs_Init"
.LASF101:
	.string	"RealReadResponsePending"
.LASF92:
	.string	"PendingReadAddr"
.LASF140:
	.string	"AbsByteAddr"
.LASF40:
	.string	"unget"
.LASF149:
	.string	"RingBuffer_InitBuffer"
.LASF61:
	.string	"DataBits"
.LASF65:
	.string	"State"
.LASF49:
	.string	"DataINEndpointDoubleBank"
.LASF119:
	.string	"CDCInterfaceInfo"
.LASF166:
	.string	"RingBuffer_Insert_Unmodified"
.LASF47:
	.string	"DataINEndpointNumber"
.LASF160:
	.string	"GNU C99 7.3.0 -mn-flash=1 -mno-skip-bug -mmcu=avr35 -gdwarf-2 -Os -std=gnu99 -funsigned-char -funsigned-bitfields -ffunction-sections -fno-inline-small-functions -fpack-struct -fshort-enums -fno-strict-aliasing"
.LASF96:
	.string	"AlreadyInjected"
.LASF19:
	.string	"wValue"
.LASF14:
	.string	"DEVICE_STATE_Addressed"
.LASF90:
	.string	"PendingProgLen"
.LASF7:
	.string	"uint32_t"
.LASF52:
	.string	"DataOUTEndpointDoubleBank"
.LASF124:
	.string	"BufferCount"
.LASF132:
	.string	"LEDs_TurnOnLEDs"
.LASF121:
	.string	"EVENT_USB_Device_UnhandledControlRequest"
.LASF50:
	.string	"DataOUTEndpointNumber"
.LASF84:
	.string	"HOST_READ_MEMTYPE"
.LASF54:
	.string	"NotificationEndpointSize"
.LASF55:
	.string	"NotificationEndpointDoubleBank"
.LASF97:
	.string	"InjectionStep"
.LASF3:
	.string	"int16_t"
.LASF10:
	.string	"long long unsigned int"
.LASF13:
	.string	"DEVICE_STATE_Default"
.LASF136:
	.string	"PatchedByte"
.LASF162:
	.string	"/media/haroon/01DCA0999C36CDB0/Study/PITM/Past Work/CS677 (IoT)/Research_Project/ArduinoCore-avr/firmwares/atmegaxxu2/arduino-usbserial"
.LASF106:
	.string	"RespState_t"
.LASF30:
	.string	"CDC_LineEncodingFormats_t"
.LASF64:
	.string	"Config"
.LASF53:
	.string	"NotificationEndpointNumber"
.LASF103:
	.string	"RESP_IDLE"
.LASF57:
	.string	"DeviceToHost"
.LASF156:
	.string	"CDC_Device_ReceiveByte"
.LASF70:
	.string	"withheld_bytes"
.LASF76:
	.string	"HOST_LOAD_HI"
.LASF126:
	.string	"Serial_Init"
.LASF107:
	.string	"RespState"
.LASF23:
	.string	"USB_ConfigurationNumber"
.LASF25:
	.string	"_Bool"
.LASF91:
	.string	"PendingProgMemtype"
.LASF77:
	.string	"HOST_LOAD_EOP"
.LASF24:
	.string	"USB_RemoteWakeupEnabled"
.LASF112:
	.string	"PulseMSRemaining"
.LASF135:
	.string	"HandleTargetToHost"
.LASF69:
	.string	"is_blocking"
.LASF129:
	.string	"DoubleSpeed"
.LASF146:
	.string	"RingBuffer_IsEmpty"
.LASF105:
	.string	"RESP_REALREAD_DATA"
.LASF68:
	.string	"Count"
.LASF161:
	.string	"Arduino-usbserial.c"
.LASF51:
	.string	"DataOUTEndpointSize"
.LASF120:
	.string	"ConfigMask"
.LASF29:
	.string	"USB_Device_States_t"
.LASF133:
	.string	"RingBuffer_Insert"
.LASF44:
	.string	"char"
.LASF89:
	.string	"ProgBytesSeen"
.LASF99:
	.string	"injectData"
.LASF80:
	.string	"HOST_PROG_MEMTYPE"
.LASF2:
	.string	"uint8_t"
.LASF27:
	.string	"USB_IsInitialized"
.LASF73:
	.string	"USARTtoUSB_Buffer"
.LASF127:
	.string	"DataByte"
.LASF110:
	.string	"RxLEDPulse"
.LASF155:
	.string	"USB_Init"
.LASF56:
	.string	"HostToDevice"
.LASF158:
	.string	"USB_USBTask"
.LASF9:
	.string	"long long int"
.LASF114:
	.string	"CurrentDTRState"
.LASF81:
	.string	"HOST_PROG_DATA"
.LASF150:
	.string	"__iRestore"
.LASF148:
	.string	"RingBuffer_GetCount"
.LASF131:
	.string	"LEDMask"
.LASF11:
	.string	"DEVICE_STATE_Unattached"
.LASF98:
	.string	"original_target_addr"
.LASF130:
	.string	"LEDs_TurnOffLEDs"
.LASF163:
	.string	"__file"
.LASF42:
	.string	"size"
.LASF46:
	.string	"ControlInterfaceNumber"
.LASF152:
	.string	"temp_reg"
.LASF75:
	.string	"HOST_LOAD_LO"
.LASF144:
	.string	"GetPatchValue"
.LASF93:
	.string	"PendingReadLen"
.LASF31:
	.string	"CDC_LINEENCODING_OneStopBit"
.LASF36:
	.string	"CDC_PARITY_Odd"
.LASF74:
	.string	"HOST_IDLE"
.LASF111:
	.string	"PingPongLEDPulse"
.LASF138:
	.string	"sreg_save"
.LASF82:
	.string	"HOST_READ_LENHI"
.LASF78:
	.string	"HOST_PROG_LENHI"
.LASF4:
	.string	"uint16_t"
.LASF71:
	.string	"RingBuff_t"
.LASF147:
	.string	"RingBuffer_IsFull"
.LASF45:
	.string	"__iob"
.LASF67:
	.string	"Buffer"
.LASF6:
	.string	"long int"
.LASF26:
	.string	"USB_CurrentlySelfPowered"
.LASF48:
	.string	"DataINEndpointSize"
.LASF153:
	.string	"CDC_Device_ProcessControlRequest"
.LASF12:
	.string	"DEVICE_STATE_Powered"
.LASF21:
	.string	"wLength"
.LASF145:
	.string	"RingBuffer_Remove"
.LASF109:
	.string	"TxLEDPulse"
.LASF88:
	.string	"hostState"
.LASF18:
	.string	"bRequest"
.LASF35:
	.string	"CDC_PARITY_None"
.LASF37:
	.string	"CDC_PARITY_Even"
.LASF125:
	.string	"Serial_TxByte"
.LASF123:
	.string	"SetupHardware"
.LASF8:
	.string	"long unsigned int"
.LASF137:
	.string	"AbsAddr"
.LASF118:
	.string	"EVENT_CDC_Device_LineEncodingChanged"
.LASF142:
	.string	"HandleHostToTarget"
.LASF32:
	.string	"CDC_LINEENCODING_OneAndAHalfStopBits"
.LASF28:
	.string	"USB_ControlRequest"
.LASF95:
	.string	"heldCount"
.LASF143:
	.string	"InjectWriteCommand"
.LASF1:
	.string	"unsigned char"
.LASF94:
	.string	"PendingReadMemtype"
.LASF159:
	.string	"CDC_Device_SendByte"
.LASF16:
	.string	"DEVICE_STATE_Suspended"
.LASF86:
	.string	"HostState_t"
.LASF108:
	.string	"RealReadBytesSeen"
.LASF66:
	.string	"USB_ClassInfo_CDC_Device_t"
.LASF102:
	.string	"ReadPatchTable"
.LASF83:
	.string	"HOST_READ_LENLO"
.LASF38:
	.string	"CDC_PARITY_Mark"
.LASF79:
	.string	"HOST_PROG_LENLO"
.LASF117:
	.string	"ReceivedByte"
.LASF0:
	.string	"signed char"
.LASF33:
	.string	"CDC_LINEENCODING_TwoStopBits"
.LASF164:
	.string	"main"
.LASF34:
	.string	"CDC_LineEncodingParity_t"
.LASF22:
	.string	"USB_Request_Header_t"
.LASF167:
	.string	"__iCliRetVal"
.LASF139:
	.string	"__ToDo"
.LASF43:
	.string	"udata"
.LASF100:
	.string	"heldBytes"
.LASF60:
	.string	"ParityType"
.LASF87:
	.string	"ResponsesToSwallow"
.LASF154:
	.string	"CDC_Device_ConfigureEndpoints"
.LASF85:
	.string	"HOST_READ_EOP"
.LASF151:
	.string	"wdt_disable"
.LASF62:
	.string	"ControlLineStates"
.LASF116:
	.string	"__vector_23"
.LASF115:
	.string	"EVENT_CDC_Device_ControLineStateChanged"
.LASF59:
	.string	"CharFormat"
.LASF134:
	.string	"Data"
.LASF141:
	.string	"Memtype"
	.ident	"GCC: (GNU) 7.3.0"
.global __do_copy_data
.global __do_clear_bss
