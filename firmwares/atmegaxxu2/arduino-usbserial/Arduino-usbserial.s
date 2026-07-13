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
.LFB75:
	.file 1 "Lib/LightweightRingBuff.h"
	.loc 1 131 0
	.cfi_startproc
.LVL0:
/* prologue: function */
/* frame size = 0 */
/* stack size = 0 */
.L__stack_usage = 0
.LBB64:
	.loc 1 132 0
	in r20,__SREG__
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
	.loc 1 133 0
	movw r30,r24
	subi r30,-128
	sbci r31,-1
	ld r26,Z
	ldd r27,Z+1
	st X,r22
	.loc 1 134 0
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
	.loc 1 137 0 discriminator 2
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
	.loc 2 70 0 discriminator 2
	out __SREG__,r20
	.loc 2 71 0 discriminator 2
.LVL5:
/* epilogue start */
.LBE68:
.LBE67:
.LBE64:
	.loc 1 139 0 discriminator 2
	ret
.LVL6:
.L2:
.LBB69:
	.loc 1 135 0
	adiw r26,1+1
	st X,r25
	st -X,r24
	sbiw r26,1
	rjmp .L3
.LBE69:
	.cfi_endproc
.LFE75:
	.size	RingBuffer_Insert_Unmodified, .-RingBuffer_Insert_Unmodified
	.section	.text.HandleHostToTarget.constprop.5,"ax",@progbits
	.type	HandleHostToTarget.constprop.5, @function
HandleHostToTarget.constprop.5:
.LFB106:
	.loc 1 191 0
	.cfi_startproc
.LVL7:
	push r28
.LCFI0:
	.cfi_def_cfa_offset 3
	.cfi_offset 28, -2
	push r29
.LCFI1:
	.cfi_def_cfa_offset 4
	.cfi_offset 29, -3
/* prologue: function */
/* frame size = 0 */
/* stack size = 2 */
.L__stack_usage = 2
.LVL8:
	.loc 1 192 0
	lds r30,hostState
	cpi r30,lo8(12)
	brsh .L4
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
	.loc 1 195 0
	ldi r24,lo8(1)
.LVL9:
	.loc 1 194 0
	cpi r22,lo8(85)
	breq .L41
	.loc 1 198 0
	ldi r24,lo8(4)
	.loc 1 197 0
	cpi r22,lo8(100)
	breq .L41
	.loc 1 200 0
	cpi r22,lo8(116)
	brne .L42
	.loc 1 201 0
	sts heldCount,__zero_reg__
	.loc 1 202 0
	lds r30,heldCount
	ldi r24,lo8(1)
	add r24,r30
	sts heldCount,r24
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	st Z,r22
	.loc 1 203 0
	ldi r24,lo8(8)
.LVL10:
.L40:
	.loc 1 298 0
	sts hostState,r24
.L4:
/* epilogue start */
	.loc 1 320 0
	pop r29
	pop r28
	ret
.LVL11:
.L8:
	.loc 1 210 0
	ldi r25,0
	sts PendingReadAddr+1,r25
	sts PendingReadAddr,r24
	.loc 1 211 0
	ldi r24,lo8(2)
.L41:
	.loc 1 242 0
	sts hostState,r24
	rjmp .L42
.L9:
	.loc 1 216 0
	lds r24,PendingReadAddr
	lds r25,PendingReadAddr+1
	or r25,r22
	sts PendingReadAddr+1,r25
	sts PendingReadAddr,r24
	.loc 1 217 0
	ldi r24,lo8(3)
	rjmp .L41
.L10:
	.loc 1 222 0
	sts hostState,__zero_reg__
.L42:
	.loc 1 243 0
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
/* epilogue start */
	.loc 1 320 0
	pop r29
	pop r28
	.loc 1 243 0
	jmp RingBuffer_Insert_Unmodified
.LVL12:
.L11:
	.loc 1 227 0
	ldi r25,0
	mov r25,r24
	clr r24
	sts PendingProgLen+1,r25
	sts PendingProgLen,r24
	.loc 1 228 0
	ldi r24,lo8(5)
	rjmp .L41
.L12:
	.loc 1 233 0
	lds r24,PendingProgLen
	lds r25,PendingProgLen+1
	or r24,r22
	sts PendingProgLen+1,r25
	sts PendingProgLen,r24
	.loc 1 234 0
	ldi r24,lo8(6)
	rjmp .L41
.L13:
	.loc 1 239 0
	sts PendingProgMemtype,r24
	.loc 1 240 0
	sts ProgBytesSeen+1,__zero_reg__
	sts ProgBytesSeen,__zero_reg__
	.loc 1 241 0
	sts heldCount,__zero_reg__
	.loc 1 242 0
	ldi r24,lo8(7)
	rjmp .L41
.L14:
	.loc 1 247 0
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
	.loc 1 248 0
	lds r30,heldCount
	ldi r24,lo8(1)
	add r24,r30
	sts heldCount,r24
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	st Z,r22
	.loc 1 249 0
	lds r24,heldCount
	cpi r24,lo8(4)
	brne .L23
	.loc 1 250 0
	lds r24,heldBytes
	sts high_jmp_byte,r24
	.loc 1 251 0
	lds r25,heldBytes+1
	sts low_jmp_byte,r25
	.loc 1 252 0
	lds r19,heldBytes+2
	sts high_addr_byte,r19
	.loc 1 253 0
	lds r18,heldBytes+3
	sts low_addr_byte,r18
	.loc 1 255 0
	sts ReadPatchTable,r24
	.loc 1 256 0
	sts ReadPatchTable+1,r25
	.loc 1 257 0
	sts ReadPatchTable+2,r19
	.loc 1 258 0
	sts ReadPatchTable+3,r18
	.loc 1 260 0
	andi r25,lo8(-2)
	cpi r25,lo8(-108)
	brne .L24
	andi r24,lo8(14)
	cpi r24,lo8(12)
	brne .L24
	.loc 1 261 0
	ldi r22,lo8(12)
.LVL13:
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL14:
	.loc 1 262 0
	ldi r22,lo8(-108)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL15:
	.loc 1 263 0
	ldi r22,lo8(-64)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL16:
	.loc 1 264 0
	ldi r22,lo8(62)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL17:
	.loc 1 265 0
	sts AlreadyInjected,__zero_reg__
.L25:
	.loc 1 271 0
	sts heldCount,__zero_reg__
.L23:
	.loc 1 277 0
	lds r24,ProgBytesSeen
	lds r25,ProgBytesSeen+1
	adiw r24,1
	sts ProgBytesSeen+1,r25
	sts ProgBytesSeen,r24
	.loc 1 278 0
	lds r18,ProgBytesSeen
	lds r19,ProgBytesSeen+1
	lds r24,PendingProgLen
	lds r25,PendingProgLen+1
	cp r18,r24
	cpc r19,r25
	breq .+2
	rjmp .L4
.L31:
	.loc 1 317 0
	sts hostState,__zero_reg__
	rjmp .L4
.LVL18:
.L24:
	ldi r28,lo8(heldBytes)
	ldi r29,hi8(heldBytes)
.LVL19:
.L26:
.LBB79:
	.loc 1 268 0
	ld r22,Y+
.LVL20:
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL21:
	.loc 1 267 0
	ldi r24,hi8(heldBytes+4)
	cpi r28,lo8(heldBytes+4)
	cpc r29,r24
	brne .L26
	rjmp .L25
.LVL22:
.L22:
.LBE79:
	.loc 1 274 0
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL23:
	rjmp .L23
.LVL24:
.L15:
	.loc 1 284 0
	lds r24,heldCount
	cpi r24,lo8(16)
	brsh .L27
	lds r30,heldCount
	ldi r24,lo8(1)
	add r24,r30
	sts heldCount,r24
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	st Z,r22
.L27:
	.loc 1 285 0
	ldi r23,0
	mov r23,r22
	clr r22
.LVL25:
	sts PendingReadLen+1,r23
	sts PendingReadLen,r22
	.loc 1 286 0
	ldi r24,lo8(9)
	rjmp .L40
.LVL26:
.L16:
	.loc 1 290 0
	lds r24,heldCount
	cpi r24,lo8(16)
	brsh .L28
	lds r30,heldCount
	ldi r24,lo8(1)
	add r24,r30
	sts heldCount,r24
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	st Z,r22
.L28:
	.loc 1 291 0
	lds r24,PendingReadLen
	lds r25,PendingReadLen+1
	or r24,r22
	sts PendingReadLen+1,r25
	sts PendingReadLen,r24
	.loc 1 292 0
	ldi r24,lo8(10)
	rjmp .L40
.L17:
	.loc 1 296 0
	lds r24,heldCount
	cpi r24,lo8(16)
	brsh .L29
	lds r30,heldCount
	ldi r24,lo8(1)
	add r24,r30
	sts heldCount,r24
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	st Z,r22
.L29:
	.loc 1 297 0
	sts PendingReadMemtype,r22
	.loc 1 298 0
	ldi r24,lo8(11)
	rjmp .L40
.L18:
	.loc 1 302 0
	lds r24,heldCount
	cpi r24,lo8(16)
	brsh .L30
	lds r30,heldCount
	ldi r24,lo8(1)
	add r24,r30
	sts heldCount,r24
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	st Z,r22
.L30:
	.loc 1 303 0
	cpi r22,lo8(32)
	breq .+2
	rjmp .L31
	.loc 1 304 0
	lds r24,AlreadyInjected
	cpse r24,__zero_reg__
	rjmp .L32
	.loc 1 305 0
	ldi r24,lo8(1)
	sts AlreadyInjected,r24
	.loc 1 306 0
	sts InjectionStep,r24
.LVL27:
.LBB80:
.LBB81:
	.loc 1 158 0
	ldi r22,lo8(85)
.LVL28:
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL29:
	.loc 1 159 0
	ldi r22,lo8(-64)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL30:
	.loc 1 160 0
	ldi r22,lo8(62)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL31:
	.loc 1 161 0
	ldi r22,lo8(32)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL32:
	.loc 1 164 0
	ldi r22,lo8(100)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL33:
	.loc 1 165 0
	ldi r22,0
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL34:
	.loc 1 166 0
	ldi r22,lo8(58)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL35:
	.loc 1 167 0
	ldi r22,lo8(70)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL36:
	.loc 1 156 0
	ldi r29,0
	ldi r28,0
.LVL37:
.L35:
	.loc 1 170 0
	cpi r28,48
	cpc r29,__zero_reg__
	brne .L33
	.loc 1 172 0
	lds r22,high_jmp_byte
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL38:
	.loc 1 173 0
	lds r22,low_jmp_byte
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL39:
	.loc 1 174 0
	lds r22,high_addr_byte
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL40:
	.loc 1 175 0
	lds r22,low_addr_byte
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL41:
	.loc 1 176 0
	ldi r28,lo8(51)
	ldi r29,0
.LVL42:
.L34:
	.loc 1 182 0
	adiw r28,1
.LVL43:
	.loc 1 169 0
	cpi r28,58
	cpc r29,__zero_reg__
	brne .L35
	.loc 1 184 0
	ldi r22,lo8(32)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL44:
.LBB82:
	.loc 1 186 0
	in r24,__SREG__
.LVL45:
.LBB83:
.LBB84:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL46:
/* #NOAPP */
.LBE84:
.LBE83:
	.loc 1 187 0
	ldi r25,lo8(2)
	sts ResponsesToSwallow,r25
.LVL47:
.LBB85:
.LBB86:
	.loc 2 70 0
	out __SREG__,r24
	.loc 2 71 0
.LVL48:
	rjmp .L31
.LVL49:
.L33:
.LBE86:
.LBE85:
.LBE82:
	.loc 1 180 0
	movw r30,r28
	subi r30,lo8(-(injectData))
	sbci r31,hi8(-(injectData))
	ld r22,Z
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL50:
	rjmp .L34
.LVL51:
.L32:
.LBE81:
.LBE80:
	.loc 1 310 0
	ldi r24,lo8(1)
	sts RealReadResponsePending,r24
.LVL52:
.LBB87:
	.loc 1 311 0
	ldi r28,0
.LVL53:
.L36:
	lds r24,heldCount
	cp r28,r24
	brlo .L37
.LBE87:
	.loc 1 314 0
	sts heldCount,__zero_reg__
	rjmp .L31
.L37:
.LBB88:
	.loc 1 312 0
	mov r30,r28
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	ld r22,Z
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL54:
	.loc 1 311 0
	subi r28,lo8(-(1))
.LVL55:
	rjmp .L36
.LBE88:
	.cfi_endproc
.LFE106:
	.size	HandleHostToTarget.constprop.5, .-HandleHostToTarget.constprop.5
	.section	.text.SetupHardware,"ax",@progbits
.global	SetupHardware
	.type	SetupHardware, @function
SetupHardware:
.LFB95:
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
.LBB95:
.LBB96:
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
.LVL56:
/* #NOAPP */
.LBE96:
.LBE95:
.LBB97:
.LBB98:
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
.LVL57:
.LBE98:
.LBE97:
.LBB99:
.LBB100:
	.file 6 "./Board/LEDs.h"
	.loc 6 69 0
	in r24,0xa
	ori r24,lo8(48)
	out 0xa,r24
	.loc 6 70 0
	in r24,0xb
	ori r24,lo8(48)
	out 0xb,r24
.LBE100:
.LBE99:
	.loc 3 150 0
	call USB_Init
.LVL58:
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
.LFE95:
	.size	SetupHardware, .-SetupHardware
	.section	.text.startup.main,"ax",@progbits
.global	main
	.type	main, @function
main:
.LFB94:
	.loc 3 81 0
	.cfi_startproc
/* prologue: function */
/* frame size = 0 */
/* stack size = 0 */
.L__stack_usage = 0
	.loc 3 82 0
	call SetupHardware
.LVL59:
	.loc 3 84 0
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	sts USBtoUSART_Buffer+133,__zero_reg__
.LVL60:
.LBB168:
.LBB169:
	.loc 1 108 0
	in r18,__SREG__
.LVL61:
.LBB170:
.LBB171:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL62:
/* #NOAPP */
.LBE171:
.LBE170:
	.loc 1 110 0
	sts USBtoUSART_Buffer+128+1,r25
	sts USBtoUSART_Buffer+128,r24
	.loc 1 111 0
	sts USBtoUSART_Buffer+130+1,r25
	sts USBtoUSART_Buffer+130,r24
	.loc 1 112 0
	sts USBtoUSART_Buffer+132,__zero_reg__
.LVL63:
.LBB172:
.LBB173:
	.loc 2 70 0
	out __SREG__,r18
	.loc 2 71 0
.LVL64:
.LBE173:
.LBE172:
.LBE169:
.LBE168:
.LBB174:
.LBB175:
	.loc 1 108 0
	in r18,__SREG__
.LVL65:
.LBB176:
.LBB177:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL66:
/* #NOAPP */
.LBE177:
.LBE176:
	.loc 1 110 0
	ldi r24,lo8(USARTtoUSB_Buffer)
	ldi r25,hi8(USARTtoUSB_Buffer)
	sts USARTtoUSB_Buffer+128+1,r25
	sts USARTtoUSB_Buffer+128,r24
	.loc 1 111 0
	sts USARTtoUSB_Buffer+130+1,r25
	sts USARTtoUSB_Buffer+130,r24
	.loc 1 112 0
	sts USARTtoUSB_Buffer+132,__zero_reg__
.LVL67:
.LBB178:
.LBB179:
	.loc 2 70 0
	out __SREG__,r18
	.loc 2 71 0
.LVL68:
.LBE179:
.LBE178:
.LBE175:
.LBE174:
	.loc 3 89 0
/* #APP */
 ;  89 "Arduino-usbserial.c" 1
	sei
 ;  0 "" 2
/* #NOAPP */
.LBB180:
.LBB181:
.LBB182:
.LBB183:
	.loc 1 145 0
	movw r16,r24
.LBE183:
.LBE182:
.LBE181:
	.loc 3 111 0
	ldi r24,lo8(3)
	mov r14,r24
.LBB192:
.LBB193:
.LBB194:
.LBB195:
	.loc 1 123 0
	ldi r28,lo8(USBtoUSART_Buffer)
	ldi r29,hi8(USBtoUSART_Buffer)
.LVL69:
.L63:
.LBE195:
.LBE194:
.LBE193:
.LBE192:
.LBB203:
.LBB204:
.LBB205:
.LBB206:
	in r25,__SREG__
.LVL70:
.LBB207:
.LBB208:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL71:
/* #NOAPP */
.LBE208:
.LBE207:
	.loc 1 123 0
	lds r24,USBtoUSART_Buffer+132
.LVL72:
.LBB209:
.LBB210:
	.loc 2 70 0
	out __SREG__,r25
	.loc 2 71 0
.LVL73:
.LBE210:
.LBE209:
.LBE206:
.LBE205:
.LBE204:
.LBE203:
	.loc 3 94 0
	cpi r24,lo8(-128)
	breq .L46
.LBB211:
	.loc 3 96 0
	ldi r24,lo8(VirtualSerial_CDC_Interface)
	ldi r25,hi8(VirtualSerial_CDC_Interface)
	call CDC_Device_ReceiveByte
.LVL74:
	.loc 3 99 0
	sbrs r25,7
.LVL75:
.LBB212:
.LBB213:
	.loc 1 428 0
	call HandleHostToTarget.constprop.5
.LVL76:
.L46:
.LBE213:
.LBE212:
.LBE211:
.LBB214:
.LBB215:
.LBB216:
	.loc 1 123 0
	in r24,__SREG__
.LVL77:
.LBB217:
.LBB218:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL78:
/* #NOAPP */
.LBE218:
.LBE217:
	.loc 1 123 0
	lds r15,USARTtoUSB_Buffer+132
.LVL79:
.LBB219:
.LBB220:
	.loc 2 70 0
	out __SREG__,r24
	.loc 2 71 0
.LVL80:
.LBE220:
.LBE219:
.LBE216:
.LBE215:
.LBE214:
	.loc 3 105 0
	sbic 0x15,0
	rjmp .L48
	.loc 3 105 0 is_stmt 0 discriminator 1
	ldi r24,lo8(96)
	cp r24,r15
	brsh .L49
.L48:
	.loc 3 107 0 is_stmt 1
	sbi 0x15,0
	.loc 3 109 0
	lds r24,USARTtoUSB_Buffer+132
	tst r24
	breq .L51
.LVL81:
.LBB221:
.LBB222:
	.loc 6 75 0
	cbi 0xb,5
.LVL82:
.LBE222:
.LBE221:
	.loc 3 111 0
	sts PulseMSRemaining,r14
.LVL83:
.L51:
	.loc 3 115 0
	dec r15
.LVL84:
	ldi r24,lo8(-1)
	cpse r15,r24
	rjmp .L54
	.loc 3 119 0
	lds r24,PulseMSRemaining
	tst r24
	breq .L56
	.loc 3 119 0 is_stmt 0 discriminator 1
	lds r24,PulseMSRemaining
	subi r24,lo8(-(-1))
	sts PulseMSRemaining,r24
	cpse r24,__zero_reg__
	rjmp .L56
.LVL85:
.LBB223:
.LBB224:
	.loc 6 80 0 is_stmt 1
	sbi 0xb,5
.LVL86:
.L56:
.LBE224:
.LBE223:
	.loc 3 123 0
	lds r24,PulseMSRemaining+1
	tst r24
	breq .L49
	.loc 3 123 0 is_stmt 0 discriminator 1
	lds r24,PulseMSRemaining+1
	subi r24,lo8(-(-1))
	sts PulseMSRemaining+1,r24
	cpse r24,__zero_reg__
	rjmp .L49
.LVL87:
.LBB225:
.LBB226:
	.loc 6 80 0 is_stmt 1
	sbi 0xb,4
.LVL88:
.L49:
.LBE226:
.LBE225:
.LBB227:
.LBB202:
.LBB201:
.LBB200:
	.loc 1 123 0
	in r25,__SREG__
.LVL89:
.LBB196:
.LBB197:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL90:
/* #NOAPP */
.LBE197:
.LBE196:
	.loc 1 123 0
	lds r24,USBtoUSART_Buffer+132
.LVL91:
.LBB198:
.LBB199:
	.loc 2 70 0
	out __SREG__,r25
	.loc 2 71 0
.LVL92:
.LBE199:
.LBE198:
.LBE200:
.LBE201:
.LBE202:
.LBE227:
	.loc 3 128 0
	tst r24
	breq .L59
.LVL93:
.LBB228:
.LBB229:
.LBB230:
	.loc 1 144 0
	in r18,__SREG__
.LVL94:
.LBB231:
.LBB232:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL95:
/* #NOAPP */
.LBE232:
.LBE231:
	.loc 1 145 0
	lds r30,USBtoUSART_Buffer+130
	lds r31,USBtoUSART_Buffer+130+1
	ld r25,Z+
.LVL96:
	.loc 1 146 0
	ldi r24,hi8(USBtoUSART_Buffer+128)
	cpi r30,lo8(USBtoUSART_Buffer+128)
	cpc r31,r24
	breq .L60
	sts USBtoUSART_Buffer+130+1,r31
	sts USBtoUSART_Buffer+130,r30
.L61:
	.loc 1 149 0
	lds r24,USBtoUSART_Buffer+132
	subi r24,lo8(-(-1))
	sts USBtoUSART_Buffer+132,r24
.LVL97:
.LBB233:
.LBB234:
	.loc 2 70 0
	out __SREG__,r18
	.loc 2 71 0
.LVL98:
.L62:
.LBE234:
.LBE233:
.LBE230:
.LBE229:
.LBE228:
.LBB237:
.LBB238:
	.loc 5 142 0
	lds r24,200
	sbrs r24,5
	rjmp .L62
	.loc 5 143 0
	sts 206,r25
.LVL99:
.LBE238:
.LBE237:
.LBB239:
.LBB240:
	.loc 6 75 0
	cbi 0xb,4
.LVL100:
.LBE240:
.LBE239:
	.loc 3 132 0
	sts PulseMSRemaining+1,r14
.LVL101:
.L59:
	.loc 3 135 0
	ldi r24,lo8(VirtualSerial_CDC_Interface)
	ldi r25,hi8(VirtualSerial_CDC_Interface)
	call CDC_Device_USBTask
.LVL102:
	.loc 3 136 0
	call USB_USBTask
.LVL103:
.LBE180:
	.loc 3 92 0
	rjmp .L63
.LVL104:
.L54:
.LBB244:
.LBB241:
.LBB190:
.LBB188:
	.loc 1 144 0
	in r25,__SREG__
.LVL105:
.LBB184:
.LBB185:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL106:
/* #NOAPP */
.LBE185:
.LBE184:
	.loc 1 145 0
	lds r30,USARTtoUSB_Buffer+130
	lds r31,USARTtoUSB_Buffer+130+1
	ld r22,Z+
.LVL107:
	.loc 1 146 0
	ldi r24,hi8(USARTtoUSB_Buffer+128)
	cpi r30,lo8(USARTtoUSB_Buffer+128)
	cpc r31,r24
	breq .L52
	sts USARTtoUSB_Buffer+130+1,r31
	sts USARTtoUSB_Buffer+130,r30
.L53:
	.loc 1 149 0
	lds r24,USARTtoUSB_Buffer+132
	subi r24,lo8(-(-1))
	sts USARTtoUSB_Buffer+132,r24
.LVL108:
.LBB186:
.LBB187:
	.loc 2 70 0
	out __SREG__,r25
	.loc 2 71 0
.LVL109:
.LBE187:
.LBE186:
.LBE188:
.LBE190:
.LBE241:
	.loc 3 116 0
	ldi r24,lo8(VirtualSerial_CDC_Interface)
	ldi r25,hi8(VirtualSerial_CDC_Interface)
	call CDC_Device_SendByte
.LVL110:
	rjmp .L51
.LVL111:
.L52:
.LBB242:
.LBB191:
.LBB189:
	.loc 1 147 0
	sts USARTtoUSB_Buffer+130+1,r17
	sts USARTtoUSB_Buffer+130,r16
	rjmp .L53
.LVL112:
.L60:
.LBE189:
.LBE191:
.LBE242:
.LBB243:
.LBB236:
.LBB235:
	sts USBtoUSART_Buffer+130+1,r29
	sts USBtoUSART_Buffer+130,r28
	rjmp .L61
.LBE235:
.LBE236:
.LBE243:
.LBE244:
	.cfi_endproc
.LFE94:
	.size	main, .-main
	.section	.text.EVENT_USB_Device_ConfigurationChanged,"ax",@progbits
.global	EVENT_USB_Device_ConfigurationChanged
	.type	EVENT_USB_Device_ConfigurationChanged, @function
EVENT_USB_Device_ConfigurationChanged:
.LFB96:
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
.LVL113:
	.cfi_endproc
.LFE96:
	.size	EVENT_USB_Device_ConfigurationChanged, .-EVENT_USB_Device_ConfigurationChanged
	.section	.text.EVENT_USB_Device_UnhandledControlRequest,"ax",@progbits
.global	EVENT_USB_Device_UnhandledControlRequest
	.type	EVENT_USB_Device_UnhandledControlRequest, @function
EVENT_USB_Device_UnhandledControlRequest:
.LFB97:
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
.LVL114:
	.cfi_endproc
.LFE97:
	.size	EVENT_USB_Device_UnhandledControlRequest, .-EVENT_USB_Device_UnhandledControlRequest
	.section	.text.EVENT_CDC_Device_LineEncodingChanged,"ax",@progbits
.global	EVENT_CDC_Device_LineEncodingChanged
	.type	EVENT_CDC_Device_LineEncodingChanged, @function
EVENT_CDC_Device_LineEncodingChanged:
.LFB98:
	.loc 3 177 0
	.cfi_startproc
.LVL115:
	push r16
.LCFI2:
	.cfi_def_cfa_offset 3
	.cfi_offset 16, -2
	push r17
.LCFI3:
	.cfi_def_cfa_offset 4
	.cfi_offset 17, -3
	push r28
.LCFI4:
	.cfi_def_cfa_offset 5
	.cfi_offset 28, -4
/* prologue: function */
/* frame size = 0 */
/* stack size = 3 */
.L__stack_usage = 3
	movw r16,r24
.LVL116:
	.loc 3 180 0
	movw r30,r24
	ldd r24,Z+20
.LVL117:
	.loc 3 183 0
	ldi r28,lo8(48)
	.loc 3 180 0
	cpi r24,lo8(1)
	breq .L78
	.loc 3 186 0
	ldi r28,lo8(32)
	.loc 3 180 0
	cpi r24,lo8(2)
	breq .L78
	.loc 3 178 0
	ldi r28,0
.L78:
.LVL118:
	.loc 3 190 0
	movw r30,r16
	ldd r24,Z+19
	cpi r24,lo8(2)
	brne .L81
	.loc 3 191 0
	ori r28,lo8(8)
.LVL119:
.L81:
	.loc 3 193 0
	movw r30,r16
	ldd r24,Z+21
	cpi r24,lo8(7)
	breq .L83
	cpi r24,lo8(8)
	breq .L84
	cpi r24,lo8(6)
	brne .L82
	.loc 3 196 0
	ori r28,lo8(2)
.LVL120:
.L82:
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
	breq .L89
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
.L86:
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
	breq .L90
	.loc 3 217 0 is_stmt 0
	ldi r24,lo8(2)
.L87:
	.loc 3 217 0 discriminator 4
	sts 200,r24
	.loc 3 218 0 is_stmt 1 discriminator 4
	ldi r24,lo8(-104)
	sts 201,r24
/* epilogue start */
	.loc 3 219 0 discriminator 4
	pop r28
.LVL121:
	pop r17
	pop r16
.LVL122:
	ret
.LVL123:
.L83:
	.loc 3 199 0
	ori r28,lo8(4)
.LVL124:
	.loc 3 200 0
	rjmp .L82
.L84:
	.loc 3 202 0
	ori r28,lo8(6)
.LVL125:
	.loc 3 203 0
	rjmp .L82
.L89:
	.loc 3 212 0
	ldi r18,lo8(16)
	ldi r19,0
	rjmp .L86
.L90:
	.loc 3 217 0
	ldi r24,0
	rjmp .L87
	.cfi_endproc
.LFE98:
	.size	EVENT_CDC_Device_LineEncodingChanged, .-EVENT_CDC_Device_LineEncodingChanged
	.section	.text.__vector_23,"ax",@progbits
.global	__vector_23
	.type	__vector_23, @function
__vector_23:
.LFB99:
	.loc 3 225 0
	.cfi_startproc
	push r1
.LCFI5:
	.cfi_def_cfa_offset 3
	.cfi_offset 1, -2
	push r0
.LCFI6:
	.cfi_def_cfa_offset 4
	.cfi_offset 0, -3
	in r0,__SREG__
	push r0
	clr __zero_reg__
	push r16
.LCFI7:
	.cfi_def_cfa_offset 5
	.cfi_offset 16, -4
	push r17
.LCFI8:
	.cfi_def_cfa_offset 6
	.cfi_offset 17, -5
	push r18
.LCFI9:
	.cfi_def_cfa_offset 7
	.cfi_offset 18, -6
	push r19
.LCFI10:
	.cfi_def_cfa_offset 8
	.cfi_offset 19, -7
	push r20
.LCFI11:
	.cfi_def_cfa_offset 9
	.cfi_offset 20, -8
	push r21
.LCFI12:
	.cfi_def_cfa_offset 10
	.cfi_offset 21, -9
	push r22
.LCFI13:
	.cfi_def_cfa_offset 11
	.cfi_offset 22, -10
	push r23
.LCFI14:
	.cfi_def_cfa_offset 12
	.cfi_offset 23, -11
	push r24
.LCFI15:
	.cfi_def_cfa_offset 13
	.cfi_offset 24, -12
	push r25
.LCFI16:
	.cfi_def_cfa_offset 14
	.cfi_offset 25, -13
	push r26
.LCFI17:
	.cfi_def_cfa_offset 15
	.cfi_offset 26, -14
	push r27
.LCFI18:
	.cfi_def_cfa_offset 16
	.cfi_offset 27, -15
	push r28
.LCFI19:
	.cfi_def_cfa_offset 17
	.cfi_offset 28, -16
	push r30
.LCFI20:
	.cfi_def_cfa_offset 18
	.cfi_offset 30, -17
	push r31
.LCFI21:
	.cfi_def_cfa_offset 19
	.cfi_offset 31, -18
/* prologue: Signal */
/* frame size = 0 */
/* stack size = 18 */
.L__stack_usage = 18
	.loc 3 226 0
	lds r24,206
.LVL126:
	.loc 3 228 0
	in r25,0x1e
	cpi r25,lo8(4)
	brne .L92
.LVL127:
.LBB257:
.LBB258:
	.loc 1 426 0
	ldi r18,lo8(USARTtoUSB_Buffer)
	ldi r19,hi8(USARTtoUSB_Buffer)
	subi r18,lo8(USBtoUSART_Buffer)
	sbci r19,hi8(USBtoUSART_Buffer)
	brne .L95
	.loc 1 428 0
	call HandleHostToTarget.constprop.5
.LVL128:
.L92:
/* epilogue start */
.LBE258:
.LBE257:
	.loc 3 230 0
	pop r31
	pop r30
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
.LVL129:
.L95:
.LBB278:
.LBB276:
.LBB259:
.LBB260:
	.loc 1 355 0
	lds r25,RespState
	cpi r25,lo8(1)
	brne .+2
	rjmp .L96
	brlo .L97
	cpi r25,lo8(2)
	brne .L92
	.loc 1 406 0
	lds r20,RealReadBytesSeen
	lds r21,RealReadBytesSeen+1
	lds r18,PendingReadLen
	lds r19,PendingReadLen+1
	cp r20,r18
	cpc r21,r19
	breq .+2
	rjmp .L106
	cpi r24,lo8(16)
	breq .+2
	rjmp .L106
	.loc 1 408 0
	ldi r22,lo8(16)
	ldi r24,lo8(USARTtoUSB_Buffer)
	ldi r25,hi8(USARTtoUSB_Buffer)
.LVL130:
	call RingBuffer_Insert_Unmodified
.LVL131:
	.loc 1 409 0
	sts RespState,__zero_reg__
	.loc 1 410 0
	sts RealReadResponsePending,__zero_reg__
	rjmp .L92
.LVL132:
.L97:
	.loc 1 357 0
	lds r25,ResponsesToSwallow
	tst r25
	breq .L99
	cpi r24,lo8(20)
	brne .L99
	.loc 1 358 0
	ldi r24,lo8(1)
.LVL133:
	sts RespState,r24
	rjmp .L92
.LVL134:
.L99:
	.loc 1 361 0
	lds r25,RealReadResponsePending
	tst r25
	breq .L100
	cpi r24,lo8(20)
	brne .L100
	.loc 1 362 0
	ldi r22,lo8(20)
	ldi r24,lo8(USARTtoUSB_Buffer)
	ldi r25,hi8(USARTtoUSB_Buffer)
.LVL135:
	call RingBuffer_Insert_Unmodified
.LVL136:
	.loc 1 363 0
	ldi r24,lo8(2)
	sts RespState,r24
	.loc 1 364 0
	sts RealReadBytesSeen+1,__zero_reg__
	sts RealReadBytesSeen,__zero_reg__
	rjmp .L92
.LVL137:
.L100:
	.loc 1 367 0
	mov r22,r24
	ldi r24,lo8(USARTtoUSB_Buffer)
	ldi r25,hi8(USARTtoUSB_Buffer)
.LVL138:
	call RingBuffer_Insert_Unmodified
.LVL139:
	rjmp .L92
.LVL140:
.L96:
	.loc 1 371 0
	cpi r24,lo8(16)
	breq .+2
	rjmp .L92
	.loc 1 372 0
	sts RespState,__zero_reg__
.LBB261:
	.loc 1 373 0
	in r25,__SREG__
.LVL141:
.LBB262:
.LBB263:
	.loc 2 50 0
/* #APP */
 ;  50 "/usr/lib/avr/include/util/atomic.h" 1
	cli
 ;  0 "" 2
.LVL142:
/* #NOAPP */
.LBE263:
.LBE262:
	.loc 1 374 0
	lds r24,ResponsesToSwallow
.LVL143:
	tst r24
	breq .L102
	.loc 1 375 0
	lds r24,ResponsesToSwallow
	subi r24,lo8(-(-1))
	sts ResponsesToSwallow,r24
.L102:
.LVL144:
.LBB264:
.LBB265:
	.loc 2 70 0
	out __SREG__,r25
	.loc 2 71 0
.LVL145:
.LBE265:
.LBE264:
.LBE261:
	.loc 1 379 0
	lds r24,ResponsesToSwallow
	cpse r24,__zero_reg__
	rjmp .L92
	.loc 1 380 0
	lds r28,InjectionStep
	cpi r28,lo8(1)
	brne .L103
	.loc 1 383 0
	ldi r22,lo8(85)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL146:
	.loc 1 384 0
	lds r22,PendingReadAddr
	lds r23,PendingReadAddr+1
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL147:
	.loc 1 385 0
	lds r24,PendingReadAddr
	lds r25,PendingReadAddr+1
	mov r22,r25
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL148:
	.loc 1 386 0
	ldi r22,lo8(32)
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL149:
	.loc 1 388 0
	sts ResponsesToSwallow,r28
	.loc 1 389 0
	ldi r24,lo8(2)
	sts InjectionStep,r24
	rjmp .L92
.L103:
	.loc 1 391 0
	lds r24,InjectionStep
	cpi r24,lo8(2)
	breq .+2
	rjmp .L92
	.loc 1 394 0
	ldi r24,lo8(1)
	sts RealReadResponsePending,r24
	.loc 1 395 0
	sts InjectionStep,__zero_reg__
.LVL150:
.LBB266:
	.loc 1 396 0
	ldi r28,0
.LVL151:
.L104:
	lds r24,heldCount
	cp r28,r24
	brlo .L105
.LBE266:
	.loc 1 399 0
	sts heldCount,__zero_reg__
	rjmp .L92
.L105:
.LBB267:
	.loc 1 397 0
	mov r30,r28
	ldi r31,0
	subi r30,lo8(-(heldBytes))
	sbci r31,hi8(-(heldBytes))
	ld r22,Z
	ldi r24,lo8(USBtoUSART_Buffer)
	ldi r25,hi8(USBtoUSART_Buffer)
	call RingBuffer_Insert_Unmodified
.LVL152:
	.loc 1 396 0
	subi r28,lo8(-(1))
.LVL153:
	rjmp .L104
.LVL154:
.L106:
.LBE267:
	.loc 1 413 0
	lds r20,PendingReadAddr
	lds r21,PendingReadAddr+1
	lds r18,RealReadBytesSeen
	lds r19,RealReadBytesSeen+1
.LVL155:
	.loc 1 414 0
	lds r25,PendingReadMemtype
.LVL156:
.LBB268:
.LBB269:
	.loc 1 337 0
	cpi r25,lo8(70)
	brne .L107
.LBE269:
.LBE268:
	.loc 1 413 0
	ldi r23,0
	ldi r22,0
	lsl r20
	rol r21
	rol r22
	rol r23
.LVL157:
	add r20,r18
	adc r21,r19
	adc r22,__zero_reg__
	adc r23,__zero_reg__
.LBB272:
.LBB270:
	.loc 1 340 0
	movw r16,r20
	movw r18,r22
	subi r16,-128
	sbci r17,125
	sbc r18,__zero_reg__
	sbc r19,__zero_reg__
	cpi r16,58
	cpc r17,__zero_reg__
	cpc r18,__zero_reg__
	cpc r19,__zero_reg__
	brlo .L110
	.loc 1 344 0
	cpi r20,4
	cpc r21,__zero_reg__
	cpc r22,__zero_reg__
	cpc r23,__zero_reg__
	brsh .L107
	.loc 1 345 0
	subi r20,lo8(-(ReadPatchTable))
	sbci r21,hi8(-(ReadPatchTable))
	movw r30,r20
	ld r22,Z
.LVL158:
.L120:
.LBE270:
.LBE272:
	.loc 1 417 0
	ldi r24,lo8(USARTtoUSB_Buffer)
	ldi r25,hi8(USARTtoUSB_Buffer)
.LVL159:
	call RingBuffer_Insert_Unmodified
.LVL160:
	.loc 1 419 0
	lds r24,RealReadBytesSeen
	lds r25,RealReadBytesSeen+1
	adiw r24,1
	sts RealReadBytesSeen+1,r25
	sts RealReadBytesSeen,r24
.LBE260:
.LBE259:
.LBE276:
.LBE278:
	.loc 3 230 0
	rjmp .L92
.LVL161:
.L110:
.LBB279:
.LBB277:
.LBB275:
.LBB274:
.LBB273:
.LBB271:
	.loc 1 341 0
	ldi r22,lo8(-1)
	rjmp .L120
.L107:
.LBE271:
.LBE273:
	.loc 1 417 0
	mov r22,r24
	rjmp .L120
.LBE274:
.LBE275:
.LBE277:
.LBE279:
	.cfi_endproc
.LFE99:
	.size	__vector_23, .-__vector_23
	.section	.text.EVENT_CDC_Device_ControLineStateChanged,"ax",@progbits
.global	EVENT_CDC_Device_ControLineStateChanged
	.type	EVENT_CDC_Device_ControLineStateChanged, @function
EVENT_CDC_Device_ControLineStateChanged:
.LFB100:
	.loc 3 237 0
	.cfi_startproc
.LVL162:
/* prologue: function */
/* frame size = 0 */
/* stack size = 0 */
.L__stack_usage = 0
	.loc 3 240 0
	movw r30,r24
	ldd r24,Z+13
.LVL163:
	sbrs r24,0
	rjmp .L122
	.loc 3 241 0
	cbi 0xb,7
	ret
.L122:
	.loc 3 243 0
	sbi 0xb,7
/* epilogue start */
	.loc 3 244 0
	ret
	.cfi_endproc
.LFE100:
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
	.local	high_jmp_byte
	.comm	high_jmp_byte,1,1
	.local	low_jmp_byte
	.comm	low_jmp_byte,1,1
	.local	high_addr_byte
	.comm	high_addr_byte,1,1
	.local	low_addr_byte
	.comm	low_addr_byte,1,1
	.local	RealReadResponsePending
	.comm	RealReadResponsePending,1,1
	.local	heldBytes
	.comm	heldBytes,16,1
	.section	.rodata
	.type	injectData, @object
	.size	injectData, 58
injectData:
	.byte	-7
	.byte	-103
	.byte	-2
	.byte	-49
	.byte	-111
	.byte	-32
	.byte	-111
	.byte	-67
	.byte	-103
	.byte	39
	.byte	-110
	.byte	-67
	.byte	-8
	.byte	-102
	.byte	-128
	.byte	-75
	.byte	-113
	.byte	63
	.byte	9
	.byte	-12
	.byte	-120
	.byte	39
	.byte	-123
	.byte	48
	.byte	8
	.byte	-16
	.byte	12
	.byte	-64
	.byte	-125
	.byte	-107
	.byte	-7
	.byte	-103
	.byte	-2
	.byte	-49
	.byte	-111
	.byte	-32
	.byte	-111
	.byte	-67
	.byte	-103
	.byte	39
	.byte	-110
	.byte	-67
	.byte	-128
	.byte	-67
	.byte	-6
	.byte	-102
	.byte	-7
	.byte	-102
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	-3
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
	.long	0x16e0
	.word	0x2
	.long	.Ldebug_abbrev0
	.byte	0x4
	.uleb128 0x1
	.long	.LASF164
	.byte	0xc
	.long	.LASF165
	.long	.LASF166
	.long	.Ldebug_ranges0+0x120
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
	.long	0x6e
	.uleb128 0x4
	.long	0x5e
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
	.long	0x8c
	.uleb128 0x5
	.long	0x7c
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
	.long	0xd7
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
	.long	0x126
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
	.long	0xd7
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
	.long	0x14b
	.byte	0x1
	.byte	0x1
	.uleb128 0x2
	.byte	0x1
	.byte	0x2
	.long	.LASF25
	.uleb128 0x4
	.long	0x14b
	.uleb128 0x5
	.long	0x14b
	.uleb128 0xb
	.long	.LASF26
	.byte	0x9
	.byte	0x7f
	.long	0x14b
	.byte	0x1
	.byte	0x1
	.uleb128 0xb
	.long	.LASF27
	.byte	0xa
	.byte	0x53
	.long	0x152
	.byte	0x1
	.byte	0x1
	.uleb128 0xb
	.long	.LASF28
	.byte	0xa
	.byte	0x5b
	.long	0x126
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
	.long	0x1a9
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
	.long	0x1d9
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
	.long	.LASF167
	.byte	0xe
	.byte	0xd
	.byte	0xf4
	.long	0x25b
	.uleb128 0xe
	.string	"buf"
	.byte	0xd
	.byte	0xf5
	.long	0x25b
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
	.long	0x288
	.byte	0x2
	.byte	0x23
	.uleb128 0x8
	.uleb128 0x10
	.string	"get"
	.byte	0xd
	.word	0x10a
	.long	0x29e
	.byte	0x2
	.byte	0x23
	.uleb128 0xa
	.uleb128 0xf
	.long	.LASF43
	.byte	0xd
	.word	0x10b
	.long	0x183
	.byte	0x2
	.byte	0x23
	.uleb128 0xc
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x261
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.long	.LASF44
	.uleb128 0x5
	.long	0x261
	.uleb128 0x12
	.byte	0x1
	.long	0x57
	.long	0x282
	.uleb128 0x13
	.long	0x261
	.uleb128 0x13
	.long	0x282
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x1d9
	.uleb128 0x11
	.byte	0x2
	.long	0x26d
	.uleb128 0x12
	.byte	0x1
	.long	0x57
	.long	0x29e
	.uleb128 0x13
	.long	0x282
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x28e
	.uleb128 0x14
	.long	0x282
	.long	0x2af
	.uleb128 0x15
	.byte	0
	.uleb128 0x16
	.long	.LASF45
	.byte	0xd
	.word	0x197
	.long	0x2a4
	.byte	0x1
	.byte	0x1
	.uleb128 0x9
	.byte	0xd
	.byte	0xe
	.byte	0x64
	.long	0x352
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
	.long	0x14b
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
	.long	0x14b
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
	.long	0x14b
	.byte	0x2
	.byte	0x23
	.uleb128 0xc
	.byte	0
	.uleb128 0x5
	.long	0x2bd
	.uleb128 0x9
	.byte	0x2
	.byte	0xe
	.byte	0x78
	.long	0x37c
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
	.long	0x3bd
	.uleb128 0xa
	.long	.LASF58
	.byte	0xe
	.byte	0x85
	.long	0x7c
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
	.long	0x3e2
	.uleb128 0xa
	.long	.LASF62
	.byte	0xe
	.byte	0x81
	.long	0x357
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0xa
	.long	.LASF63
	.byte	0xe
	.byte	0x8d
	.long	0x37c
	.byte	0x2
	.byte	0x23
	.uleb128 0x2
	.byte	0
	.uleb128 0x9
	.byte	0x16
	.byte	0xe
	.byte	0x62
	.long	0x407
	.uleb128 0xa
	.long	.LASF64
	.byte	0xe
	.byte	0x73
	.long	0x352
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0xa
	.long	.LASF65
	.byte	0xe
	.byte	0x90
	.long	0x3bd
	.byte	0x2
	.byte	0x23
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.long	.LASF66
	.byte	0xe
	.byte	0x93
	.long	0x3e2
	.uleb128 0x9
	.byte	0x87
	.byte	0x1
	.byte	0x18
	.long	0x473
	.uleb128 0xa
	.long	.LASF67
	.byte	0x1
	.byte	0x1a
	.long	0x473
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0xe
	.string	"In"
	.byte	0x1
	.byte	0x1b
	.long	0x483
	.byte	0x3
	.byte	0x23
	.uleb128 0x80
	.uleb128 0xe
	.string	"Out"
	.byte	0x1
	.byte	0x1c
	.long	0x483
	.byte	0x3
	.byte	0x23
	.uleb128 0x82
	.uleb128 0xa
	.long	.LASF68
	.byte	0x1
	.byte	0x1d
	.long	0x30
	.byte	0x3
	.byte	0x23
	.uleb128 0x84
	.uleb128 0xa
	.long	.LASF69
	.byte	0x1
	.byte	0x1e
	.long	0x14b
	.byte	0x3
	.byte	0x23
	.uleb128 0x85
	.uleb128 0xa
	.long	.LASF70
	.byte	0x1
	.byte	0x1f
	.long	0x30
	.byte	0x3
	.byte	0x23
	.uleb128 0x86
	.byte	0
	.uleb128 0x14
	.long	0x30
	.long	0x483
	.uleb128 0x17
	.long	0x6e
	.byte	0x7f
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x30
	.uleb128 0x3
	.long	.LASF71
	.byte	0x1
	.byte	0x20
	.long	0x412
	.uleb128 0xb
	.long	.LASF72
	.byte	0x1
	.byte	0x22
	.long	0x489
	.byte	0x1
	.byte	0x1
	.uleb128 0xb
	.long	.LASF73
	.byte	0x1
	.byte	0x23
	.long	0x489
	.byte	0x1
	.byte	0x1
	.uleb128 0x18
	.long	.LASF87
	.byte	0x1
	.byte	0x25
	.long	0x3b
	.byte	0x5
	.byte	0x3
	.long	ResponsesToSwallow
	.uleb128 0x19
	.byte	0x7
	.byte	0x1
	.long	0x45
	.byte	0x1
	.byte	0x30
	.long	0x515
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
	.uleb128 0x3
	.long	.LASF86
	.byte	0x1
	.byte	0x3f
	.long	0x4bf
	.uleb128 0x4
	.long	0x515
	.uleb128 0x18
	.long	.LASF88
	.byte	0x1
	.byte	0x41
	.long	0x520
	.byte	0x5
	.byte	0x3
	.long	hostState
	.uleb128 0x18
	.long	.LASF89
	.byte	0x1
	.byte	0x42
	.long	0x69
	.byte	0x5
	.byte	0x3
	.long	ProgBytesSeen
	.uleb128 0x18
	.long	.LASF90
	.byte	0x1
	.byte	0x43
	.long	0x69
	.byte	0x5
	.byte	0x3
	.long	PendingProgLen
	.uleb128 0x18
	.long	.LASF91
	.byte	0x1
	.byte	0x44
	.long	0x3b
	.byte	0x5
	.byte	0x3
	.long	PendingProgMemtype
	.uleb128 0x18
	.long	.LASF92
	.byte	0x1
	.byte	0x47
	.long	0x69
	.byte	0x5
	.byte	0x3
	.long	PendingReadAddr
	.uleb128 0x18
	.long	.LASF93
	.byte	0x1
	.byte	0x48
	.long	0x69
	.byte	0x5
	.byte	0x3
	.long	PendingReadLen
	.uleb128 0x18
	.long	.LASF94
	.byte	0x1
	.byte	0x49
	.long	0x3b
	.byte	0x5
	.byte	0x3
	.long	PendingReadMemtype
	.uleb128 0x18
	.long	.LASF95
	.byte	0x1
	.byte	0x4b
	.long	0x3b
	.byte	0x5
	.byte	0x3
	.long	heldCount
	.uleb128 0x18
	.long	.LASF96
	.byte	0x1
	.byte	0x4d
	.long	0x3b
	.byte	0x5
	.byte	0x3
	.long	AlreadyInjected
	.uleb128 0x18
	.long	.LASF97
	.byte	0x1
	.byte	0x4e
	.long	0x3b
	.byte	0x5
	.byte	0x3
	.long	InjectionStep
	.uleb128 0x14
	.long	0x40
	.long	0x5df
	.uleb128 0x17
	.long	0x6e
	.byte	0x39
	.byte	0
	.uleb128 0x5
	.long	0x5cf
	.uleb128 0x18
	.long	.LASF98
	.byte	0x1
	.byte	0x54
	.long	0x5df
	.byte	0x5
	.byte	0x3
	.long	injectData
	.uleb128 0x14
	.long	0x30
	.long	0x605
	.uleb128 0x17
	.long	0x6e
	.byte	0xf
	.byte	0
	.uleb128 0x18
	.long	.LASF99
	.byte	0x1
	.byte	0x60
	.long	0x5f5
	.byte	0x5
	.byte	0x3
	.long	heldBytes
	.uleb128 0x18
	.long	.LASF100
	.byte	0x1
	.byte	0x61
	.long	0x3b
	.byte	0x5
	.byte	0x3
	.long	RealReadResponsePending
	.uleb128 0x18
	.long	.LASF101
	.byte	0x1
	.byte	0x62
	.long	0x30
	.byte	0x5
	.byte	0x3
	.long	low_addr_byte
	.uleb128 0x18
	.long	.LASF102
	.byte	0x1
	.byte	0x63
	.long	0x30
	.byte	0x5
	.byte	0x3
	.long	high_addr_byte
	.uleb128 0x18
	.long	.LASF103
	.byte	0x1
	.byte	0x64
	.long	0x30
	.byte	0x5
	.byte	0x3
	.long	low_jmp_byte
	.uleb128 0x18
	.long	.LASF104
	.byte	0x1
	.byte	0x65
	.long	0x30
	.byte	0x5
	.byte	0x3
	.long	high_jmp_byte
	.uleb128 0x14
	.long	0x30
	.long	0x67b
	.uleb128 0x17
	.long	0x6e
	.byte	0x3
	.byte	0
	.uleb128 0x18
	.long	.LASF105
	.byte	0x1
	.byte	0x66
	.long	0x66b
	.byte	0x5
	.byte	0x3
	.long	ReadPatchTable
	.uleb128 0x1a
	.byte	0x7
	.byte	0x1
	.long	0x45
	.byte	0x1
	.word	0x143
	.long	0x6ad
	.uleb128 0x8
	.long	.LASF106
	.byte	0
	.uleb128 0x8
	.long	.LASF107
	.byte	0x1
	.uleb128 0x8
	.long	.LASF108
	.byte	0x2
	.byte	0
	.uleb128 0x1b
	.long	.LASF109
	.byte	0x1
	.word	0x147
	.long	0x68c
	.uleb128 0x4
	.long	0x6ad
	.uleb128 0x1c
	.long	.LASF110
	.byte	0x1
	.word	0x149
	.long	0x6b9
	.byte	0x5
	.byte	0x3
	.long	RespState
	.uleb128 0x1c
	.long	.LASF111
	.byte	0x1
	.word	0x14a
	.long	0x69
	.byte	0x5
	.byte	0x3
	.long	RealReadBytesSeen
	.uleb128 0x1d
	.long	0x494
	.byte	0x3
	.byte	0x28
	.byte	0x5
	.byte	0x3
	.long	USBtoUSART_Buffer
	.uleb128 0x1d
	.long	0x4a1
	.byte	0x3
	.byte	0x2b
	.byte	0x5
	.byte	0x3
	.long	USARTtoUSB_Buffer
	.uleb128 0x9
	.byte	0x3
	.byte	0x3
	.byte	0x2e
	.long	0x72f
	.uleb128 0xa
	.long	.LASF112
	.byte	0x3
	.byte	0x30
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0
	.uleb128 0xa
	.long	.LASF113
	.byte	0x3
	.byte	0x31
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x1
	.uleb128 0xa
	.long	.LASF114
	.byte	0x3
	.byte	0x32
	.long	0x30
	.byte	0x2
	.byte	0x23
	.uleb128 0x2
	.byte	0
	.uleb128 0x4
	.long	0x6fc
	.uleb128 0x1e
	.long	.LASF115
	.byte	0x3
	.byte	0x33
	.long	0x72f
	.byte	0x1
	.byte	0x5
	.byte	0x3
	.long	PulseMSRemaining
	.uleb128 0x1e
	.long	.LASF116
	.byte	0x3
	.byte	0x39
	.long	0x407
	.byte	0x1
	.byte	0x5
	.byte	0x3
	.long	VirtualSerial_CDC_Interface
	.uleb128 0x1f
	.byte	0x1
	.long	.LASF118
	.byte	0x3
	.byte	0xec
	.byte	0x1
	.long	.LFB100
	.long	.LFE100
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0x791
	.uleb128 0x20
	.long	.LASF122
	.byte	0x3
	.byte	0xec
	.long	0x797
	.long	.LLST62
	.uleb128 0x21
	.long	.LASF117
	.byte	0x3
	.byte	0xee
	.long	0x14b
	.long	.LLST63
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x407
	.uleb128 0x5
	.long	0x791
	.uleb128 0x22
	.byte	0x1
	.long	.LASF119
	.byte	0x3
	.byte	0xe0
	.byte	0x1
	.long	.LFB99
	.long	.LFE99
	.long	.LLST50
	.byte	0x1
	.long	0x9ca
	.uleb128 0x21
	.long	.LASF120
	.byte	0x3
	.byte	0xe2
	.long	0x30
	.long	.LLST51
	.uleb128 0x23
	.long	0xfe6
	.long	.LBB257
	.long	.Ldebug_ranges0+0x98
	.byte	0x3
	.byte	0xe5
	.uleb128 0x24
	.long	0xff4
	.uleb128 0x25
	.long	0x1000
	.long	.LLST52
	.uleb128 0x26
	.long	0x1018
	.long	.LBB259
	.long	.Ldebug_ranges0+0xb8
	.byte	0x1
	.word	0x1b0
	.long	0x9bf
	.uleb128 0x27
	.long	0x1026
	.byte	0x6
	.byte	0x3
	.long	USARTtoUSB_Buffer
	.byte	0x9f
	.uleb128 0x25
	.long	0x1032
	.long	.LLST53
	.uleb128 0x28
	.long	.Ldebug_ranges0+0xd0
	.uleb128 0x29
	.long	0x103e
	.uleb128 0x2a
	.long	0x104a
	.long	.LLST54
	.uleb128 0x2b
	.long	0x1056
	.long	.LBB261
	.long	.LBE261
	.long	0x86c
	.uleb128 0x2a
	.long	0x105b
	.long	.LLST55
	.uleb128 0x2a
	.long	0x1067
	.long	.LLST56
	.uleb128 0x2c
	.long	0x12c0
	.long	.LBB262
	.long	.LBE262
	.byte	0x1
	.word	0x175
	.uleb128 0x2d
	.long	0x12a1
	.long	.LBB264
	.long	.LBE264
	.byte	0x1
	.word	0x175
	.uleb128 0x25
	.long	0x12ae
	.long	.LLST57
	.byte	0
	.byte	0
	.uleb128 0x2e
	.long	0x1074
	.long	.Ldebug_ranges0+0xe8
	.long	0x89b
	.uleb128 0x2a
	.long	0x1075
	.long	.LLST58
	.uleb128 0x2f
	.long	.LVL152
	.long	0x1174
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
	.long	0x1081
	.long	.LBB268
	.long	.Ldebug_ranges0+0x100
	.byte	0x1
	.word	0x19e
	.long	0x8cb
	.uleb128 0x25
	.long	0x10ab
	.long	.LLST59
	.uleb128 0x25
	.long	0x109f
	.long	.LLST60
	.uleb128 0x25
	.long	0x1093
	.long	.LLST61
	.byte	0
	.uleb128 0x31
	.long	.LVL131
	.long	0x1174
	.long	0x8ec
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
	.long	.LVL136
	.long	0x1174
	.long	0x90d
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
	.long	.LVL139
	.long	0x1174
	.long	0x929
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
	.long	.LVL146
	.long	0x1174
	.long	0x94b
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
	.long	.LVL147
	.long	0x1174
	.long	0x967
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
	.long	.LVL148
	.long	0x1174
	.long	0x983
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
	.long	.LVL149
	.long	0x1174
	.long	0x9a5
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
	.long	.LVL160
	.long	0x1174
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
	.long	.LVL128
	.long	0x12fc
	.byte	0
	.byte	0
	.uleb128 0x22
	.byte	0x1
	.long	.LASF121
	.byte	0x3
	.byte	0xb0
	.byte	0x1
	.long	.LFB98
	.long	.LFE98
	.long	.LLST47
	.byte	0x1
	.long	0xa03
	.uleb128 0x20
	.long	.LASF122
	.byte	0x3
	.byte	0xb0
	.long	0x797
	.long	.LLST48
	.uleb128 0x21
	.long	.LASF123
	.byte	0x3
	.byte	0xb2
	.long	0x30
	.long	.LLST49
	.byte	0
	.uleb128 0x1f
	.byte	0x1
	.long	.LASF124
	.byte	0x3
	.byte	0xa7
	.byte	0x1
	.long	.LFB97
	.long	.LFE97
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0xa37
	.uleb128 0x33
	.long	.LVL114
	.byte	0x1
	.long	0x1686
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
	.long	.LASF125
	.byte	0x3
	.byte	0xa1
	.byte	0x1
	.long	.LFB96
	.long	.LFE96
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0xa6b
	.uleb128 0x33
	.long	.LVL113
	.byte	0x1
	.long	0x1693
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
	.long	.LASF126
	.byte	0x3
	.byte	0x8d
	.byte	0x1
	.long	.LFB95
	.long	.LFE95
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0xaeb
	.uleb128 0x34
	.long	0x12cd
	.long	.LBB95
	.long	.LBE95
	.byte	0x3
	.byte	0x91
	.long	0xaac
	.uleb128 0x35
	.long	0x12ed
	.long	.LBB96
	.long	.LBE96
	.uleb128 0x29
	.long	0x12ee
	.byte	0
	.byte	0
	.uleb128 0x34
	.long	0xf87
	.long	.LBB97
	.long	.LBE97
	.byte	0x3
	.byte	0x94
	.long	0xad2
	.uleb128 0x25
	.long	0xf94
	.long	.LLST12
	.uleb128 0x25
	.long	0xf9f
	.long	.LLST13
	.byte	0
	.uleb128 0x36
	.long	0xfdd
	.long	.LBB99
	.long	.LBE99
	.byte	0x3
	.byte	0x95
	.uleb128 0x32
	.long	.LVL58
	.long	0x16a0
	.byte	0
	.uleb128 0x37
	.byte	0x1
	.long	.LASF168
	.byte	0x3
	.byte	0x50
	.byte	0x1
	.long	0x57
	.long	.LFB94
	.long	.LFE94
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0xf6e
	.uleb128 0x38
	.long	.Ldebug_ranges0+0x30
	.long	0xea2
	.uleb128 0x21
	.long	.LASF127
	.byte	0x3
	.byte	0x68
	.long	0x30
	.long	.LLST20
	.uleb128 0x39
	.long	.LBB211
	.long	.LBE211
	.long	0xb81
	.uleb128 0x21
	.long	.LASF120
	.byte	0x3
	.byte	0x60
	.long	0x4c
	.long	.LLST33
	.uleb128 0x34
	.long	0xfe6
	.long	.LBB212
	.long	.LBE212
	.byte	0x3
	.byte	0x64
	.long	0xb68
	.uleb128 0x25
	.long	0x1000
	.long	.LLST34
	.uleb128 0x24
	.long	0xff4
	.uleb128 0x32
	.long	.LVL76
	.long	0x12fc
	.byte	0
	.uleb128 0x2f
	.long	.LVL74
	.long	0x16ae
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
	.long	0x1134
	.long	.LBB181
	.long	.Ldebug_ranges0+0x48
	.byte	0x3
	.byte	0x74
	.long	0xbed
	.uleb128 0x24
	.long	0x1145
	.uleb128 0x28
	.long	.Ldebug_ranges0+0x48
	.uleb128 0x2a
	.long	0x1150
	.long	.LLST21
	.uleb128 0x3b
	.long	0x115b
	.long	.Ldebug_ranges0+0x48
	.uleb128 0x2a
	.long	0x115c
	.long	.LLST22
	.uleb128 0x2a
	.long	0x1167
	.long	.LLST23
	.uleb128 0x36
	.long	0x12c0
	.long	.LBB184
	.long	.LBE184
	.byte	0x1
	.byte	0x90
	.uleb128 0x3c
	.long	0x12a1
	.long	.LBB186
	.long	.LBE186
	.byte	0x1
	.byte	0x90
	.uleb128 0x25
	.long	0x12ae
	.long	.LLST24
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x3a
	.long	0x11f6
	.long	.LBB192
	.long	.Ldebug_ranges0+0x68
	.byte	0x3
	.byte	0x80
	.long	0xc6e
	.uleb128 0x24
	.long	0x1207
	.uleb128 0x23
	.long	0x1230
	.long	.LBB193
	.long	.Ldebug_ranges0+0x68
	.byte	0x1
	.byte	0x80
	.uleb128 0x24
	.long	0x1241
	.uleb128 0x28
	.long	.Ldebug_ranges0+0x68
	.uleb128 0x2a
	.long	0x124c
	.long	.LLST25
	.uleb128 0x3b
	.long	0x1257
	.long	.Ldebug_ranges0+0x68
	.uleb128 0x2a
	.long	0x1258
	.long	.LLST26
	.uleb128 0x2a
	.long	0x1263
	.long	.LLST27
	.uleb128 0x36
	.long	0x12c0
	.long	.LBB196
	.long	.LBE196
	.byte	0x1
	.byte	0x7b
	.uleb128 0x3c
	.long	0x12a1
	.long	.LBB198
	.long	.LBE198
	.byte	0x1
	.byte	0x7b
	.uleb128 0x25
	.long	0x12ae
	.long	.LLST28
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x34
	.long	0x1213
	.long	.LBB203
	.long	.LBE203
	.byte	0x3
	.byte	0x5e
	.long	0xcf7
	.uleb128 0x24
	.long	0x1224
	.uleb128 0x3c
	.long	0x1230
	.long	.LBB204
	.long	.LBE204
	.byte	0x1
	.byte	0x7f
	.uleb128 0x24
	.long	0x1241
	.uleb128 0x3d
	.long	.LBB205
	.long	.LBE205
	.uleb128 0x2a
	.long	0x124c
	.long	.LLST29
	.uleb128 0x35
	.long	0x1257
	.long	.LBB206
	.long	.LBE206
	.uleb128 0x2a
	.long	0x1258
	.long	.LLST30
	.uleb128 0x2a
	.long	0x1263
	.long	.LLST31
	.uleb128 0x36
	.long	0x12c0
	.long	.LBB207
	.long	.LBE207
	.byte	0x1
	.byte	0x7b
	.uleb128 0x3c
	.long	0x12a1
	.long	.LBB209
	.long	.LBE209
	.byte	0x1
	.byte	0x7b
	.uleb128 0x25
	.long	0x12ae
	.long	.LLST32
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x34
	.long	0x1230
	.long	.LBB214
	.long	.LBE214
	.byte	0x3
	.byte	0x68
	.long	0xd6b
	.uleb128 0x24
	.long	0x1241
	.uleb128 0x3d
	.long	.LBB215
	.long	.LBE215
	.uleb128 0x2a
	.long	0x124c
	.long	.LLST35
	.uleb128 0x35
	.long	0x1257
	.long	.LBB216
	.long	.LBE216
	.uleb128 0x2a
	.long	0x1258
	.long	.LLST36
	.uleb128 0x2a
	.long	0x1263
	.long	.LLST37
	.uleb128 0x36
	.long	0x12c0
	.long	.LBB217
	.long	.LBE217
	.byte	0x1
	.byte	0x7b
	.uleb128 0x3c
	.long	0x12a1
	.long	.LBB219
	.long	.LBE219
	.byte	0x1
	.byte	0x7b
	.uleb128 0x25
	.long	0x12ae
	.long	.LLST38
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x34
	.long	0xfc4
	.long	.LBB221
	.long	.LBE221
	.byte	0x3
	.byte	0x6e
	.long	0xd88
	.uleb128 0x25
	.long	0xfd1
	.long	.LLST39
	.byte	0
	.uleb128 0x34
	.long	0xfab
	.long	.LBB223
	.long	.LBE223
	.byte	0x3
	.byte	0x78
	.long	0xda5
	.uleb128 0x25
	.long	0xfb8
	.long	.LLST40
	.byte	0
	.uleb128 0x34
	.long	0xfab
	.long	.LBB225
	.long	.LBE225
	.byte	0x3
	.byte	0x7c
	.long	0xdc2
	.uleb128 0x25
	.long	0xfb8
	.long	.LLST41
	.byte	0
	.uleb128 0x3a
	.long	0x1134
	.long	.LBB228
	.long	.Ldebug_ranges0+0x80
	.byte	0x3
	.byte	0x81
	.long	0xe2e
	.uleb128 0x24
	.long	0x1145
	.uleb128 0x28
	.long	.Ldebug_ranges0+0x80
	.uleb128 0x2a
	.long	0x1150
	.long	.LLST42
	.uleb128 0x3b
	.long	0x115b
	.long	.Ldebug_ranges0+0x80
	.uleb128 0x2a
	.long	0x115c
	.long	.LLST43
	.uleb128 0x2a
	.long	0x1167
	.long	.LLST44
	.uleb128 0x36
	.long	0x12c0
	.long	.LBB231
	.long	.LBE231
	.byte	0x1
	.byte	0x90
	.uleb128 0x3c
	.long	0x12a1
	.long	.LBB233
	.long	.LBE233
	.byte	0x1
	.byte	0x90
	.uleb128 0x25
	.long	0x12ae
	.long	.LLST45
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x34
	.long	0xf6e
	.long	.LBB237
	.long	.LBE237
	.byte	0x3
	.byte	0x81
	.long	0xe47
	.uleb128 0x24
	.long	0xf7b
	.byte	0
	.uleb128 0x34
	.long	0xfc4
	.long	.LBB239
	.long	.LBE239
	.byte	0x3
	.byte	0x83
	.long	0xe64
	.uleb128 0x25
	.long	0xfd1
	.long	.LLST46
	.byte	0
	.uleb128 0x31
	.long	.LVL102
	.long	0x16bc
	.long	0xe80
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
	.long	.LVL103
	.long	0x16c9
	.uleb128 0x2f
	.long	.LVL110
	.long	0x16d6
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
	.long	0x1270
	.long	.LBB168
	.long	.LBE168
	.byte	0x3
	.byte	0x56
	.long	0xf03
	.uleb128 0x24
	.long	0x127d
	.uleb128 0x35
	.long	0x1288
	.long	.LBB169
	.long	.LBE169
	.uleb128 0x2a
	.long	0x1289
	.long	.LLST14
	.uleb128 0x2a
	.long	0x1294
	.long	.LLST15
	.uleb128 0x36
	.long	0x12c0
	.long	.LBB170
	.long	.LBE170
	.byte	0x1
	.byte	0x6c
	.uleb128 0x3c
	.long	0x12a1
	.long	.LBB172
	.long	.LBE172
	.byte	0x1
	.byte	0x6c
	.uleb128 0x25
	.long	0x12ae
	.long	.LLST16
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x34
	.long	0x1270
	.long	.LBB174
	.long	.LBE174
	.byte	0x3
	.byte	0x57
	.long	0xf64
	.uleb128 0x24
	.long	0x127d
	.uleb128 0x35
	.long	0x1288
	.long	.LBB175
	.long	.LBE175
	.uleb128 0x2a
	.long	0x1289
	.long	.LLST17
	.uleb128 0x2a
	.long	0x1294
	.long	.LLST18
	.uleb128 0x36
	.long	0x12c0
	.long	.LBB176
	.long	.LBE176
	.byte	0x1
	.byte	0x6c
	.uleb128 0x3c
	.long	0x12a1
	.long	.LBB178
	.long	.LBE178
	.byte	0x1
	.byte	0x6c
	.uleb128 0x25
	.long	0x12ae
	.long	.LLST19
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x32
	.long	.LVL59
	.long	0xa6b
	.byte	0
	.uleb128 0x3e
	.long	.LASF128
	.byte	0x5
	.byte	0x8c
	.byte	0x1
	.byte	0x3
	.long	0xf87
	.uleb128 0x3f
	.long	.LASF130
	.byte	0x5
	.byte	0x8c
	.long	0x268
	.byte	0
	.uleb128 0x3e
	.long	.LASF129
	.byte	0x5
	.byte	0x63
	.byte	0x1
	.byte	0x3
	.long	0xfab
	.uleb128 0x3f
	.long	.LASF131
	.byte	0x5
	.byte	0x63
	.long	0x87
	.uleb128 0x3f
	.long	.LASF132
	.byte	0x5
	.byte	0x64
	.long	0x157
	.byte	0
	.uleb128 0x3e
	.long	.LASF133
	.byte	0x6
	.byte	0x4e
	.byte	0x1
	.byte	0x3
	.long	0xfc4
	.uleb128 0x3f
	.long	.LASF134
	.byte	0x6
	.byte	0x4e
	.long	0x40
	.byte	0
	.uleb128 0x3e
	.long	.LASF135
	.byte	0x6
	.byte	0x49
	.byte	0x1
	.byte	0x3
	.long	0xfdd
	.uleb128 0x3f
	.long	.LASF134
	.byte	0x6
	.byte	0x49
	.long	0x40
	.byte	0
	.uleb128 0x40
	.long	.LASF169
	.byte	0x6
	.byte	0x43
	.byte	0x1
	.byte	0x3
	.uleb128 0x41
	.long	.LASF136
	.byte	0x1
	.word	0x1a8
	.byte	0x1
	.byte	0x3
	.long	0x100d
	.uleb128 0x42
	.long	.LASF67
	.byte	0x1
	.word	0x1a8
	.long	0x1013
	.uleb128 0x42
	.long	.LASF137
	.byte	0x1
	.word	0x1a8
	.long	0x40
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x489
	.uleb128 0x5
	.long	0x100d
	.uleb128 0x41
	.long	.LASF138
	.byte	0x1
	.word	0x15f
	.byte	0x1
	.byte	0x3
	.long	0x1081
	.uleb128 0x42
	.long	.LASF67
	.byte	0x1
	.word	0x15f
	.long	0x1013
	.uleb128 0x42
	.long	.LASF137
	.byte	0x1
	.word	0x15f
	.long	0x40
	.uleb128 0x43
	.long	.LASF139
	.byte	0x1
	.word	0x160
	.long	0x30
	.uleb128 0x43
	.long	.LASF140
	.byte	0x1
	.word	0x161
	.long	0x7c
	.uleb128 0x44
	.long	0x1074
	.uleb128 0x43
	.long	.LASF141
	.byte	0x1
	.word	0x175
	.long	0x30
	.uleb128 0x43
	.long	.LASF142
	.byte	0x1
	.word	0x175
	.long	0x30
	.byte	0
	.uleb128 0x45
	.uleb128 0x46
	.string	"i"
	.byte	0x1
	.word	0x18c
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x47
	.long	.LASF148
	.byte	0x1
	.word	0x150
	.byte	0x1
	.long	0x30
	.byte	0x3
	.long	0x10b8
	.uleb128 0x42
	.long	.LASF143
	.byte	0x1
	.word	0x150
	.long	0x7c
	.uleb128 0x42
	.long	.LASF144
	.byte	0x1
	.word	0x150
	.long	0x30
	.uleb128 0x42
	.long	.LASF139
	.byte	0x1
	.word	0x150
	.long	0x483
	.byte	0
	.uleb128 0x3e
	.long	.LASF145
	.byte	0x1
	.byte	0xbf
	.byte	0x1
	.byte	0x3
	.long	0x10f8
	.uleb128 0x3f
	.long	.LASF67
	.byte	0x1
	.byte	0xbf
	.long	0x1013
	.uleb128 0x3f
	.long	.LASF137
	.byte	0x1
	.byte	0xbf
	.long	0x40
	.uleb128 0x44
	.long	0x10eb
	.uleb128 0x46
	.string	"i"
	.byte	0x1
	.word	0x10b
	.long	0x30
	.byte	0
	.uleb128 0x45
	.uleb128 0x46
	.string	"i"
	.byte	0x1
	.word	0x137
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x3e
	.long	.LASF146
	.byte	0x1
	.byte	0x9b
	.byte	0x1
	.byte	0x3
	.long	0x1134
	.uleb128 0x3f
	.long	.LASF67
	.byte	0x1
	.byte	0x9b
	.long	0x1013
	.uleb128 0x48
	.long	.LASF147
	.byte	0x1
	.byte	0x9c
	.long	0x5e
	.uleb128 0x45
	.uleb128 0x48
	.long	.LASF141
	.byte	0x1
	.byte	0xba
	.long	0x30
	.uleb128 0x48
	.long	.LASF142
	.byte	0x1
	.byte	0xba
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x49
	.long	.LASF149
	.byte	0x1
	.byte	0x8d
	.byte	0x1
	.long	0x30
	.byte	0x3
	.long	0x1174
	.uleb128 0x3f
	.long	.LASF67
	.byte	0x1
	.byte	0x8d
	.long	0x1013
	.uleb128 0x48
	.long	.LASF137
	.byte	0x1
	.byte	0x8f
	.long	0x30
	.uleb128 0x45
	.uleb128 0x48
	.long	.LASF141
	.byte	0x1
	.byte	0x90
	.long	0x30
	.uleb128 0x48
	.long	.LASF142
	.byte	0x1
	.byte	0x90
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x4a
	.long	.LASF170
	.byte	0x1
	.byte	0x82
	.byte	0x1
	.long	.LFB75
	.long	.LFE75
	.byte	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.byte	0x1
	.long	0x11f6
	.uleb128 0x20
	.long	.LASF67
	.byte	0x1
	.byte	0x82
	.long	0x1013
	.long	.LLST0
	.uleb128 0x4b
	.long	.LASF137
	.byte	0x1
	.byte	0x82
	.long	0x40
	.byte	0x1
	.byte	0x66
	.uleb128 0x28
	.long	.Ldebug_ranges0+0
	.uleb128 0x21
	.long	.LASF141
	.byte	0x1
	.byte	0x84
	.long	0x30
	.long	.LLST1
	.uleb128 0x21
	.long	.LASF142
	.byte	0x1
	.byte	0x84
	.long	0x30
	.long	.LLST2
	.uleb128 0x36
	.long	0x12c0
	.long	.LBB65
	.long	.LBE65
	.byte	0x1
	.byte	0x84
	.uleb128 0x3c
	.long	0x12a1
	.long	.LBB67
	.long	.LBE67
	.byte	0x1
	.byte	0x84
	.uleb128 0x25
	.long	0x12ae
	.long	.LLST3
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x49
	.long	.LASF150
	.byte	0x1
	.byte	0x80
	.byte	0x1
	.long	0x14b
	.byte	0x3
	.long	0x1213
	.uleb128 0x3f
	.long	.LASF67
	.byte	0x1
	.byte	0x80
	.long	0x1013
	.byte	0
	.uleb128 0x49
	.long	.LASF151
	.byte	0x1
	.byte	0x7f
	.byte	0x1
	.long	0x14b
	.byte	0x3
	.long	0x1230
	.uleb128 0x3f
	.long	.LASF67
	.byte	0x1
	.byte	0x7f
	.long	0x1013
	.byte	0
	.uleb128 0x49
	.long	.LASF152
	.byte	0x1
	.byte	0x78
	.byte	0x1
	.long	0x30
	.byte	0x3
	.long	0x1270
	.uleb128 0x3f
	.long	.LASF67
	.byte	0x1
	.byte	0x78
	.long	0x1013
	.uleb128 0x48
	.long	.LASF68
	.byte	0x1
	.byte	0x7a
	.long	0x30
	.uleb128 0x45
	.uleb128 0x48
	.long	.LASF141
	.byte	0x1
	.byte	0x7b
	.long	0x30
	.uleb128 0x48
	.long	.LASF142
	.byte	0x1
	.byte	0x7b
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x3e
	.long	.LASF153
	.byte	0x1
	.byte	0x6a
	.byte	0x1
	.byte	0x3
	.long	0x12a1
	.uleb128 0x3f
	.long	.LASF67
	.byte	0x1
	.byte	0x6a
	.long	0x1013
	.uleb128 0x45
	.uleb128 0x48
	.long	.LASF141
	.byte	0x1
	.byte	0x6c
	.long	0x30
	.uleb128 0x48
	.long	.LASF142
	.byte	0x1
	.byte	0x6c
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x3e
	.long	.LASF154
	.byte	0x2
	.byte	0x44
	.byte	0x1
	.byte	0x3
	.long	0x12ba
	.uleb128 0x4c
	.string	"__s"
	.byte	0x2
	.byte	0x44
	.long	0x12ba
	.byte	0
	.uleb128 0x11
	.byte	0x2
	.long	0x40
	.uleb128 0x4d
	.long	.LASF171
	.byte	0x2
	.byte	0x30
	.byte	0x1
	.long	0x30
	.byte	0x3
	.uleb128 0x41
	.long	.LASF155
	.byte	0x4
	.word	0x1ec
	.byte	0x1
	.byte	0x3
	.long	0x12fc
	.uleb128 0x44
	.long	0x12ed
	.uleb128 0x43
	.long	.LASF156
	.byte	0x4
	.word	0x1f0
	.long	0x30
	.byte	0
	.uleb128 0x45
	.uleb128 0x43
	.long	.LASF156
	.byte	0x4
	.word	0x202
	.long	0x30
	.byte	0
	.byte	0
	.uleb128 0x4e
	.long	0x10b8
	.long	.LFB106
	.long	.LFE106
	.long	.LLST4
	.byte	0x1
	.long	0x1686
	.uleb128 0x25
	.long	0x10d0
	.long	.LLST5
	.uleb128 0x27
	.long	0x10c5
	.byte	0x6
	.byte	0x3
	.long	USBtoUSART_Buffer
	.byte	0x9f
	.uleb128 0x2b
	.long	0x10db
	.long	.LBB79
	.long	.LBE79
	.long	0x135a
	.uleb128 0x2a
	.long	0x10e0
	.long	.LLST6
	.uleb128 0x2f
	.long	.LVL21
	.long	0x1174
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
	.long	0x10f8
	.long	.LBB80
	.long	.LBE80
	.byte	0x1
	.word	0x133
	.long	0x159a
	.uleb128 0x24
	.long	0x1105
	.uleb128 0x3d
	.long	.LBB81
	.long	.LBE81
	.uleb128 0x2a
	.long	0x1110
	.long	.LLST7
	.uleb128 0x2b
	.long	0x111b
	.long	.LBB82
	.long	.LBE82
	.long	0x13d1
	.uleb128 0x2a
	.long	0x111c
	.long	.LLST8
	.uleb128 0x2a
	.long	0x1127
	.long	.LLST9
	.uleb128 0x36
	.long	0x12c0
	.long	.LBB83
	.long	.LBE83
	.byte	0x1
	.byte	0xba
	.uleb128 0x3c
	.long	0x12a1
	.long	.LBB85
	.long	.LBE85
	.byte	0x1
	.byte	0xba
	.uleb128 0x25
	.long	0x12ae
	.long	.LLST10
	.byte	0
	.byte	0
	.uleb128 0x31
	.long	.LVL29
	.long	0x1174
	.long	0x13f3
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
	.long	.LVL30
	.long	0x1174
	.long	0x1415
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
	.long	.LVL31
	.long	0x1174
	.long	0x1437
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
	.long	.LVL32
	.long	0x1174
	.long	0x1459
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
	.long	.LVL33
	.long	0x1174
	.long	0x147b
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
	.long	.LVL34
	.long	0x1174
	.long	0x149c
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
	.long	.LVL35
	.long	0x1174
	.long	0x14be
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
	.byte	0x3a
	.byte	0
	.uleb128 0x31
	.long	.LVL36
	.long	0x1174
	.long	0x14e0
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
	.long	.LVL38
	.long	0x1174
	.long	0x14fc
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
	.long	.LVL39
	.long	0x1174
	.long	0x1518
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
	.long	.LVL40
	.long	0x1174
	.long	0x1534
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
	.long	.LVL41
	.long	0x1174
	.long	0x1550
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
	.long	.LVL44
	.long	0x1174
	.long	0x1572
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
	.long	.LVL50
	.long	0x1174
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
	.byte	0xa
	.byte	0x8c
	.sleb128 0
	.byte	0x3
	.long	injectData
	.byte	0x22
	.byte	0x94
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x2e
	.long	0x10eb
	.long	.Ldebug_ranges0+0x18
	.long	0x15c9
	.uleb128 0x2a
	.long	0x10ec
	.long	.LLST11
	.uleb128 0x2f
	.long	.LVL54
	.long	0x1174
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
	.long	.LVL12
	.byte	0x1
	.long	0x1174
	.long	0x15e6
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
	.long	.LVL14
	.long	0x1174
	.long	0x1607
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
	.long	.LVL15
	.long	0x1174
	.long	0x1629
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
	.long	.LVL16
	.long	0x1174
	.long	0x164b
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
	.long	.LVL17
	.long	0x1174
	.long	0x166d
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
	.long	.LVL23
	.long	0x1174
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
	.long	.LASF157
	.long	.LASF157
	.byte	0xe
	.byte	0xa5
	.uleb128 0x51
	.byte	0x1
	.byte	0x1
	.long	.LASF158
	.long	.LASF158
	.byte	0xe
	.byte	0x9e
	.uleb128 0x52
	.byte	0x1
	.byte	0x1
	.long	.LASF159
	.long	.LASF159
	.byte	0xf
	.word	0x123
	.uleb128 0x52
	.byte	0x1
	.byte	0x1
	.long	.LASF160
	.long	.LASF160
	.byte	0xe
	.word	0x106
	.uleb128 0x51
	.byte	0x1
	.byte	0x1
	.long	.LASF161
	.long	.LASF161
	.byte	0xe
	.byte	0xac
	.uleb128 0x51
	.byte	0x1
	.byte	0x1
	.long	.LASF162
	.long	.LASF162
	.byte	0xa
	.byte	0xb2
	.uleb128 0x51
	.byte	0x1
	.byte	0x1
	.long	.LASF163
	.long	.LASF163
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
	.uleb128 0x35
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x26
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
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x18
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
	.uleb128 0xa
	.byte	0
	.byte	0
	.uleb128 0x19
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
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1a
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
	.uleb128 0x1b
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
	.uleb128 0x2
	.uleb128 0xa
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
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x55
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x3c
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
	.byte	0
	.byte	0
	.uleb128 0x49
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
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x20
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x4a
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
	.uleb128 0x4b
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
	.uleb128 0xa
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
	.long	.LVL162
	.long	.LVL163
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.long	.LVL163
	.long	.LFE100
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
	.long	.LVL162
	.long	.LVL163
	.word	0x7
	.byte	0x88
	.sleb128 13
	.byte	0x94
	.byte	0x1
	.byte	0x31
	.byte	0x1a
	.byte	0x9f
	.long	.LVL163
	.long	.LFE100
	.word	0x5
	.byte	0x88
	.sleb128 0
	.byte	0x31
	.byte	0x1a
	.byte	0x9f
	.long	0
	.long	0
.LLST50:
	.long	.LFB99
	.long	.LCFI5
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.long	.LCFI5
	.long	.LCFI6
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 3
	.long	.LCFI6
	.long	.LCFI7
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 4
	.long	.LCFI7
	.long	.LCFI8
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 5
	.long	.LCFI8
	.long	.LCFI9
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 6
	.long	.LCFI9
	.long	.LCFI10
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 7
	.long	.LCFI10
	.long	.LCFI11
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 8
	.long	.LCFI11
	.long	.LCFI12
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 9
	.long	.LCFI12
	.long	.LCFI13
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 10
	.long	.LCFI13
	.long	.LCFI14
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 11
	.long	.LCFI14
	.long	.LCFI15
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 12
	.long	.LCFI15
	.long	.LCFI16
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 13
	.long	.LCFI16
	.long	.LCFI17
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 14
	.long	.LCFI17
	.long	.LCFI18
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 15
	.long	.LCFI18
	.long	.LCFI19
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 16
	.long	.LCFI19
	.long	.LCFI20
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 17
	.long	.LCFI20
	.long	.LCFI21
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 18
	.long	.LCFI21
	.long	.LFE99
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 19
	.long	0
	.long	0
.LLST51:
	.long	.LVL126
	.long	.LVL128-1
	.word	0x1
	.byte	0x68
	.long	.LVL129
	.long	.LVL130
	.word	0x1
	.byte	0x68
	.long	.LVL132
	.long	.LVL133
	.word	0x1
	.byte	0x68
	.long	.LVL134
	.long	.LVL135
	.word	0x1
	.byte	0x68
	.long	.LVL137
	.long	.LVL138
	.word	0x1
	.byte	0x68
	.long	.LVL138
	.long	.LVL139-1
	.word	0x1
	.byte	0x66
	.long	.LVL140
	.long	.LVL143
	.word	0x1
	.byte	0x68
	.long	.LVL154
	.long	.LVL159
	.word	0x1
	.byte	0x68
	.long	.LVL161
	.long	.LFE99
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST52:
	.long	.LVL127
	.long	.LVL128-1
	.word	0x1
	.byte	0x68
	.long	.LVL129
	.long	.LVL130
	.word	0x1
	.byte	0x68
	.long	.LVL132
	.long	.LVL133
	.word	0x1
	.byte	0x68
	.long	.LVL134
	.long	.LVL135
	.word	0x1
	.byte	0x68
	.long	.LVL137
	.long	.LVL138
	.word	0x1
	.byte	0x68
	.long	.LVL138
	.long	.LVL139-1
	.word	0x1
	.byte	0x66
	.long	.LVL140
	.long	.LVL143
	.word	0x1
	.byte	0x68
	.long	.LVL154
	.long	.LVL159
	.word	0x1
	.byte	0x68
	.long	.LVL161
	.long	.LFE99
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST53:
	.long	.LVL129
	.long	.LVL130
	.word	0x1
	.byte	0x68
	.long	.LVL132
	.long	.LVL133
	.word	0x1
	.byte	0x68
	.long	.LVL134
	.long	.LVL135
	.word	0x1
	.byte	0x68
	.long	.LVL137
	.long	.LVL138
	.word	0x1
	.byte	0x68
	.long	.LVL138
	.long	.LVL139-1
	.word	0x1
	.byte	0x66
	.long	.LVL140
	.long	.LVL143
	.word	0x1
	.byte	0x68
	.long	.LVL154
	.long	.LVL159
	.word	0x1
	.byte	0x68
	.long	.LVL161
	.long	.LFE99
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST54:
	.long	.LVL155
	.long	.LVL157
	.word	0x10
	.byte	0x84
	.sleb128 0
	.byte	0xa
	.word	0xffff
	.byte	0x1a
	.byte	0x31
	.byte	0x24
	.byte	0x82
	.sleb128 0
	.byte	0xa
	.word	0xffff
	.byte	0x1a
	.byte	0x22
	.byte	0x9f
	.long	0
	.long	0
.LLST55:
	.long	.LVL141
	.long	.LVL145
	.word	0x1
	.byte	0x69
	.long	0
	.long	0
.LLST56:
	.long	.LVL142
	.long	.LVL144
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL144
	.long	.LVL154
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST57:
	.long	.LVL144
	.long	.LVL154
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2095
	.sleb128 0
	.long	0
	.long	0
.LLST58:
	.long	.LVL150
	.long	.LVL151
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	.LVL151
	.long	.LVL154
	.word	0x1
	.byte	0x6c
	.long	0
	.long	0
.LLST59:
	.long	.LVL156
	.long	.LVL158
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2064
	.sleb128 0
	.long	.LVL161
	.long	.LFE99
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2064
	.sleb128 0
	.long	0
	.long	0
.LLST60:
	.long	.LVL156
	.long	.LVL157
	.word	0x1
	.byte	0x69
	.long	0
	.long	0
.LLST61:
	.long	.LVL156
	.long	.LVL157
	.word	0x10
	.byte	0x84
	.sleb128 0
	.byte	0xa
	.word	0xffff
	.byte	0x1a
	.byte	0x31
	.byte	0x24
	.byte	0x82
	.sleb128 0
	.byte	0xa
	.word	0xffff
	.byte	0x1a
	.byte	0x22
	.byte	0x9f
	.long	0
	.long	0
.LLST47:
	.long	.LFB98
	.long	.LCFI2
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 2
	.long	.LCFI2
	.long	.LCFI3
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 3
	.long	.LCFI3
	.long	.LCFI4
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 4
	.long	.LCFI4
	.long	.LFE98
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 5
	.long	0
	.long	0
.LLST48:
	.long	.LVL115
	.long	.LVL117
	.word	0x6
	.byte	0x68
	.byte	0x93
	.uleb128 0x1
	.byte	0x69
	.byte	0x93
	.uleb128 0x1
	.long	.LVL117
	.long	.LVL122
	.word	0x6
	.byte	0x60
	.byte	0x93
	.uleb128 0x1
	.byte	0x61
	.byte	0x93
	.uleb128 0x1
	.long	.LVL122
	.long	.LVL123
	.word	0x6
	.byte	0x6e
	.byte	0x93
	.uleb128 0x1
	.byte	0x6f
	.byte	0x93
	.uleb128 0x1
	.long	.LVL123
	.long	.LFE98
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
	.long	.LVL116
	.long	.LVL118
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	.LVL118
	.long	.LVL121
	.word	0x1
	.byte	0x6c
	.long	.LVL123
	.long	.LFE98
	.word	0x1
	.byte	0x6c
	.long	0
	.long	0
.LLST12:
	.long	.LVL56
	.long	.LVL57
	.word	0x4
	.byte	0xa
	.word	0x2580
	.byte	0x9f
	.long	0
	.long	0
.LLST13:
	.long	.LVL56
	.long	.LVL57
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST20:
	.long	.LVL83
	.long	.LVL88
	.word	0x1
	.byte	0x5f
	.long	.LVL104
	.long	.LVL112
	.word	0x1
	.byte	0x5f
	.long	0
	.long	0
.LLST33:
	.long	.LVL74
	.long	.LVL76-1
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
	.long	.LVL75
	.long	.LVL76-1
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST21:
	.long	.LVL107
	.long	.LVL109
	.word	0x1
	.byte	0x66
	.long	.LVL111
	.long	.LVL112
	.word	0x1
	.byte	0x66
	.long	0
	.long	0
.LLST22:
	.long	.LVL105
	.long	.LVL109
	.word	0x1
	.byte	0x69
	.long	.LVL111
	.long	.LVL112
	.word	0x1
	.byte	0x69
	.long	0
	.long	0
.LLST23:
	.long	.LVL106
	.long	.LVL108
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL108
	.long	.LVL111
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	.LVL111
	.long	.LVL112
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	0
	.long	0
.LLST24:
	.long	.LVL108
	.long	.LVL111
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2992
	.sleb128 0
	.long	0
	.long	0
.LLST25:
	.long	.LVL91
	.long	.LVL92
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST26:
	.long	.LVL89
	.long	.LVL92
	.word	0x1
	.byte	0x69
	.long	0
	.long	0
.LLST27:
	.long	.LVL90
	.long	.LVL91
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL91
	.long	.LVL104
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	.LVL112
	.long	.LFE94
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST28:
	.long	.LVL91
	.long	.LVL97
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3120
	.sleb128 0
	.long	.LVL97
	.long	.LVL101
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3569
	.sleb128 0
	.long	.LVL112
	.long	.LFE94
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3120
	.sleb128 0
	.long	0
	.long	0
.LLST29:
	.long	.LVL72
	.long	.LVL73
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST30:
	.long	.LVL70
	.long	.LVL73
	.word	0x1
	.byte	0x69
	.long	0
	.long	0
.LLST31:
	.long	.LVL71
	.long	.LVL72
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL72
	.long	.LFE94
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST32:
	.long	.LVL72
	.long	.LVL79
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3257
	.sleb128 0
	.long	.LVL79
	.long	.LVL83
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3374
	.sleb128 0
	.long	.LVL91
	.long	.LVL97
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3120
	.sleb128 0
	.long	.LVL97
	.long	.LVL101
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3569
	.sleb128 0
	.long	.LVL108
	.long	.LVL111
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2992
	.sleb128 0
	.long	.LVL112
	.long	.LFE94
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3120
	.sleb128 0
	.long	0
	.long	0
.LLST35:
	.long	.LVL79
	.long	.LVL80
	.word	0x1
	.byte	0x5f
	.long	0
	.long	0
.LLST36:
	.long	.LVL77
	.long	.LVL80
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST37:
	.long	.LVL78
	.long	.LVL79
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL79
	.long	.LFE94
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST38:
	.long	.LVL79
	.long	.LVL83
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3374
	.sleb128 0
	.long	.LVL91
	.long	.LVL97
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3120
	.sleb128 0
	.long	.LVL97
	.long	.LVL101
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3569
	.sleb128 0
	.long	.LVL108
	.long	.LVL111
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2992
	.sleb128 0
	.long	.LVL112
	.long	.LFE94
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3120
	.sleb128 0
	.long	0
	.long	0
.LLST39:
	.long	.LVL81
	.long	.LVL82
	.word	0x3
	.byte	0x8
	.byte	0x20
	.byte	0x9f
	.long	0
	.long	0
.LLST40:
	.long	.LVL85
	.long	.LVL86
	.word	0x3
	.byte	0x8
	.byte	0x20
	.byte	0x9f
	.long	0
	.long	0
.LLST41:
	.long	.LVL87
	.long	.LVL88
	.word	0x2
	.byte	0x40
	.byte	0x9f
	.long	0
	.long	0
.LLST42:
	.long	.LVL96
	.long	.LVL98
	.word	0x1
	.byte	0x69
	.long	.LVL112
	.long	.LFE94
	.word	0x1
	.byte	0x69
	.long	0
	.long	0
.LLST43:
	.long	.LVL94
	.long	.LVL98
	.word	0x1
	.byte	0x62
	.long	.LVL112
	.long	.LFE94
	.word	0x1
	.byte	0x62
	.long	0
	.long	0
.LLST44:
	.long	.LVL95
	.long	.LVL97
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL97
	.long	.LVL101
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	.LVL112
	.long	.LFE94
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	0
	.long	0
.LLST45:
	.long	.LVL97
	.long	.LVL101
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3569
	.sleb128 0
	.long	0
	.long	0
.LLST46:
	.long	.LVL99
	.long	.LVL100
	.word	0x2
	.byte	0x40
	.byte	0x9f
	.long	0
	.long	0
.LLST14:
	.long	.LVL61
	.long	.LVL64
	.word	0x1
	.byte	0x62
	.long	0
	.long	0
.LLST15:
	.long	.LVL62
	.long	.LVL63
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL63
	.long	.LFE94
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST16:
	.long	.LVL63
	.long	.LVL67
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3783
	.sleb128 0
	.long	.LVL67
	.long	.LVL69
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3880
	.sleb128 0
	.long	.LVL72
	.long	.LVL79
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3257
	.sleb128 0
	.long	.LVL79
	.long	.LVL83
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3374
	.sleb128 0
	.long	.LVL91
	.long	.LVL97
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3120
	.sleb128 0
	.long	.LVL97
	.long	.LVL101
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3569
	.sleb128 0
	.long	.LVL108
	.long	.LVL111
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2992
	.sleb128 0
	.long	.LVL112
	.long	.LFE94
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3120
	.sleb128 0
	.long	0
	.long	0
.LLST17:
	.long	.LVL65
	.long	.LVL68
	.word	0x1
	.byte	0x62
	.long	0
	.long	0
.LLST18:
	.long	.LVL66
	.long	.LVL67
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL67
	.long	.LFE94
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST19:
	.long	.LVL67
	.long	.LVL69
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3880
	.sleb128 0
	.long	.LVL72
	.long	.LVL79
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3257
	.sleb128 0
	.long	.LVL79
	.long	.LVL83
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3374
	.sleb128 0
	.long	.LVL91
	.long	.LVL97
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3120
	.sleb128 0
	.long	.LVL97
	.long	.LVL101
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3569
	.sleb128 0
	.long	.LVL108
	.long	.LVL111
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+2992
	.sleb128 0
	.long	.LVL112
	.long	.LFE94
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+3120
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
	.long	.LFE75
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
	.byte	0x64
	.long	.LVL6
	.long	.LFE75
	.word	0x1
	.byte	0x64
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
	.long	.LVL6
	.long	.LFE75
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	0
	.long	0
.LLST3:
	.long	.LVL4
	.long	.LVL6
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+4526
	.sleb128 0
	.long	0
	.long	0
.LLST4:
	.long	.LFB106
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
	.long	.LFE106
	.word	0x3
	.byte	0x92
	.uleb128 0x20
	.sleb128 4
	.long	0
	.long	0
.LLST5:
	.long	.LVL7
	.long	.LVL9
	.word	0x1
	.byte	0x68
	.long	.LVL9
	.long	.LVL10
	.word	0x1
	.byte	0x66
	.long	.LVL10
	.long	.LVL11
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	.LVL11
	.long	.LVL12-1
	.word	0x1
	.byte	0x66
	.long	.LVL12-1
	.long	.LVL12
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	.LVL12
	.long	.LVL13
	.word	0x1
	.byte	0x66
	.long	.LVL13
	.long	.LVL14-1
	.word	0x2
	.byte	0x8e
	.sleb128 0
	.long	.LVL14-1
	.long	.LVL18
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	.LVL18
	.long	.LVL19
	.word	0x1
	.byte	0x66
	.long	.LVL19
	.long	.LVL22
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	.LVL22
	.long	.LVL23-1
	.word	0x1
	.byte	0x66
	.long	.LVL23-1
	.long	.LVL24
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	.LVL24
	.long	.LVL25
	.word	0x1
	.byte	0x66
	.long	.LVL25
	.long	.LVL26
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	.LVL26
	.long	.LVL28
	.word	0x1
	.byte	0x66
	.long	.LVL28
	.long	.LVL51
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	.LVL51
	.long	.LVL53
	.word	0x1
	.byte	0x66
	.long	.LVL53
	.long	.LFE106
	.word	0x4
	.byte	0xf3
	.uleb128 0x1
	.byte	0x68
	.byte	0x9f
	.long	0
	.long	0
.LLST6:
	.long	.LVL19
	.long	.LVL20
	.word	0x9
	.byte	0x8c
	.sleb128 0
	.byte	0x3
	.long	heldBytes
	.byte	0x1c
	.byte	0x9f
	.long	.LVL20
	.long	.LVL21
	.word	0xb
	.byte	0x8c
	.sleb128 0
	.byte	0x3
	.long	heldBytes
	.byte	0x1c
	.byte	0x31
	.byte	0x1c
	.byte	0x9f
	.long	.LVL21
	.long	.LVL22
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
	.long	.LVL27
	.long	.LVL37
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	.LVL37
	.long	.LVL41
	.word	0x6
	.byte	0x6c
	.byte	0x93
	.uleb128 0x1
	.byte	0x6d
	.byte	0x93
	.uleb128 0x1
	.long	.LVL41
	.long	.LVL42
	.word	0x3
	.byte	0x8
	.byte	0x33
	.byte	0x9f
	.long	.LVL42
	.long	.LVL51
	.word	0x6
	.byte	0x6c
	.byte	0x93
	.uleb128 0x1
	.byte	0x6d
	.byte	0x93
	.uleb128 0x1
	.long	0
	.long	0
.LLST8:
	.long	.LVL45
	.long	.LVL48
	.word	0x1
	.byte	0x68
	.long	0
	.long	0
.LLST9:
	.long	.LVL46
	.long	.LVL47
	.word	0x2
	.byte	0x31
	.byte	0x9f
	.long	.LVL47
	.long	.LVL49
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	0
	.long	0
.LLST10:
	.long	.LVL47
	.long	.LVL49
	.word	0x6
	.byte	0xf2
	.long	.Ldebug_info0+5014
	.sleb128 0
	.long	0
	.long	0
.LLST11:
	.long	.LVL52
	.long	.LVL53
	.word	0x2
	.byte	0x30
	.byte	0x9f
	.long	.LVL53
	.long	.LFE106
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
	.long	.LFB75
	.long	.LFE75-.LFB75
	.long	.LFB106
	.long	.LFE106-.LFB106
	.long	.LFB95
	.long	.LFE95-.LFB95
	.long	.LFB94
	.long	.LFE94-.LFB94
	.long	.LFB96
	.long	.LFE96-.LFB96
	.long	.LFB97
	.long	.LFE97-.LFB97
	.long	.LFB98
	.long	.LFE98-.LFB98
	.long	.LFB99
	.long	.LFE99-.LFB99
	.long	.LFB100
	.long	.LFE100-.LFB100
	.long	0
	.long	0
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.long	.LBB64
	.long	.LBE64
	.long	.LBB69
	.long	.LBE69
	.long	0
	.long	0
	.long	.LBB87
	.long	.LBE87
	.long	.LBB88
	.long	.LBE88
	.long	0
	.long	0
	.long	.LBB180
	.long	.LBE180
	.long	.LBB244
	.long	.LBE244
	.long	0
	.long	0
	.long	.LBB181
	.long	.LBE181
	.long	.LBB241
	.long	.LBE241
	.long	.LBB242
	.long	.LBE242
	.long	0
	.long	0
	.long	.LBB192
	.long	.LBE192
	.long	.LBB227
	.long	.LBE227
	.long	0
	.long	0
	.long	.LBB228
	.long	.LBE228
	.long	.LBB243
	.long	.LBE243
	.long	0
	.long	0
	.long	.LBB257
	.long	.LBE257
	.long	.LBB278
	.long	.LBE278
	.long	.LBB279
	.long	.LBE279
	.long	0
	.long	0
	.long	.LBB259
	.long	.LBE259
	.long	.LBB275
	.long	.LBE275
	.long	0
	.long	0
	.long	.LBB260
	.long	.LBE260
	.long	.LBB274
	.long	.LBE274
	.long	0
	.long	0
	.long	.LBB266
	.long	.LBE266
	.long	.LBB267
	.long	.LBE267
	.long	0
	.long	0
	.long	.LBB268
	.long	.LBE268
	.long	.LBB272
	.long	.LBE272
	.long	.LBB273
	.long	.LBE273
	.long	0
	.long	0
	.long	.LFB75
	.long	.LFE75
	.long	.LFB106
	.long	.LFE106
	.long	.LFB95
	.long	.LFE95
	.long	.LFB94
	.long	.LFE94
	.long	.LFB96
	.long	.LFE96
	.long	.LFB97
	.long	.LFE97
	.long	.LFB98
	.long	.LFE98
	.long	.LFB99
	.long	.LFE99
	.long	.LFB100
	.long	.LFE100
	.long	0
	.long	0
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF20:
	.string	"wIndex"
.LASF107:
	.string	"RESP_SWALLOW_FRAME"
.LASF131:
	.string	"BaudRate"
.LASF161:
	.string	"CDC_Device_USBTask"
.LASF116:
	.string	"VirtualSerial_CDC_Interface"
.LASF63:
	.string	"LineEncoding"
.LASF125:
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
.LASF147:
	.string	"index"
.LASF169:
	.string	"LEDs_Init"
.LASF100:
	.string	"RealReadResponsePending"
.LASF102:
	.string	"high_addr_byte"
.LASF92:
	.string	"PendingReadAddr"
.LASF143:
	.string	"AbsByteAddr"
.LASF40:
	.string	"unget"
.LASF153:
	.string	"RingBuffer_InitBuffer"
.LASF61:
	.string	"DataBits"
.LASF65:
	.string	"State"
.LASF49:
	.string	"DataINEndpointDoubleBank"
.LASF122:
	.string	"CDCInterfaceInfo"
.LASF170:
	.string	"RingBuffer_Insert_Unmodified"
.LASF47:
	.string	"DataINEndpointNumber"
.LASF164:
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
.LASF127:
	.string	"BufferCount"
.LASF135:
	.string	"LEDs_TurnOnLEDs"
.LASF124:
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
.LASF139:
	.string	"PatchedByte"
.LASF166:
	.string	"/media/haroon/01DCA0999C36CDB0/Study/PITM/Past Work/CS677 (IoT)/Research_Project/ArduinoCore-avr/firmwares/atmegaxxu2/arduino-usbserial"
.LASF109:
	.string	"RespState_t"
.LASF30:
	.string	"CDC_LineEncodingFormats_t"
.LASF64:
	.string	"Config"
.LASF53:
	.string	"NotificationEndpointNumber"
.LASF106:
	.string	"RESP_IDLE"
.LASF57:
	.string	"DeviceToHost"
.LASF160:
	.string	"CDC_Device_ReceiveByte"
.LASF70:
	.string	"withheld_bytes"
.LASF76:
	.string	"HOST_LOAD_HI"
.LASF129:
	.string	"Serial_Init"
.LASF110:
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
.LASF115:
	.string	"PulseMSRemaining"
.LASF138:
	.string	"HandleTargetToHost"
.LASF69:
	.string	"is_blocking"
.LASF132:
	.string	"DoubleSpeed"
.LASF150:
	.string	"RingBuffer_IsEmpty"
.LASF108:
	.string	"RESP_REALREAD_DATA"
.LASF68:
	.string	"Count"
.LASF165:
	.string	"Arduino-usbserial.c"
.LASF51:
	.string	"DataOUTEndpointSize"
.LASF123:
	.string	"ConfigMask"
.LASF29:
	.string	"USB_Device_States_t"
.LASF136:
	.string	"RingBuffer_Insert"
.LASF44:
	.string	"char"
.LASF89:
	.string	"ProgBytesSeen"
.LASF98:
	.string	"injectData"
.LASF80:
	.string	"HOST_PROG_MEMTYPE"
.LASF2:
	.string	"uint8_t"
.LASF27:
	.string	"USB_IsInitialized"
.LASF73:
	.string	"USARTtoUSB_Buffer"
.LASF130:
	.string	"DataByte"
.LASF113:
	.string	"RxLEDPulse"
.LASF159:
	.string	"USB_Init"
.LASF56:
	.string	"HostToDevice"
.LASF162:
	.string	"USB_USBTask"
.LASF9:
	.string	"long long int"
.LASF117:
	.string	"CurrentDTRState"
.LASF103:
	.string	"low_jmp_byte"
.LASF81:
	.string	"HOST_PROG_DATA"
.LASF154:
	.string	"__iRestore"
.LASF152:
	.string	"RingBuffer_GetCount"
.LASF134:
	.string	"LEDMask"
.LASF11:
	.string	"DEVICE_STATE_Unattached"
.LASF133:
	.string	"LEDs_TurnOffLEDs"
.LASF167:
	.string	"__file"
.LASF42:
	.string	"size"
.LASF46:
	.string	"ControlInterfaceNumber"
.LASF156:
	.string	"temp_reg"
.LASF75:
	.string	"HOST_LOAD_LO"
.LASF148:
	.string	"GetPatchValue"
.LASF93:
	.string	"PendingReadLen"
.LASF31:
	.string	"CDC_LINEENCODING_OneStopBit"
.LASF36:
	.string	"CDC_PARITY_Odd"
.LASF74:
	.string	"HOST_IDLE"
.LASF114:
	.string	"PingPongLEDPulse"
.LASF141:
	.string	"sreg_save"
.LASF82:
	.string	"HOST_READ_LENHI"
.LASF78:
	.string	"HOST_PROG_LENHI"
.LASF4:
	.string	"uint16_t"
.LASF71:
	.string	"RingBuff_t"
.LASF151:
	.string	"RingBuffer_IsFull"
.LASF45:
	.string	"__iob"
.LASF101:
	.string	"low_addr_byte"
.LASF67:
	.string	"Buffer"
.LASF6:
	.string	"long int"
.LASF26:
	.string	"USB_CurrentlySelfPowered"
.LASF48:
	.string	"DataINEndpointSize"
.LASF157:
	.string	"CDC_Device_ProcessControlRequest"
.LASF12:
	.string	"DEVICE_STATE_Powered"
.LASF21:
	.string	"wLength"
.LASF149:
	.string	"RingBuffer_Remove"
.LASF112:
	.string	"TxLEDPulse"
.LASF88:
	.string	"hostState"
.LASF18:
	.string	"bRequest"
.LASF35:
	.string	"CDC_PARITY_None"
.LASF37:
	.string	"CDC_PARITY_Even"
.LASF128:
	.string	"Serial_TxByte"
.LASF126:
	.string	"SetupHardware"
.LASF8:
	.string	"long unsigned int"
.LASF140:
	.string	"AbsAddr"
.LASF121:
	.string	"EVENT_CDC_Device_LineEncodingChanged"
.LASF145:
	.string	"HandleHostToTarget"
.LASF32:
	.string	"CDC_LINEENCODING_OneAndAHalfStopBits"
.LASF28:
	.string	"USB_ControlRequest"
.LASF95:
	.string	"heldCount"
.LASF146:
	.string	"InjectWriteCommand"
.LASF1:
	.string	"unsigned char"
.LASF94:
	.string	"PendingReadMemtype"
.LASF163:
	.string	"CDC_Device_SendByte"
.LASF16:
	.string	"DEVICE_STATE_Suspended"
.LASF86:
	.string	"HostState_t"
.LASF111:
	.string	"RealReadBytesSeen"
.LASF66:
	.string	"USB_ClassInfo_CDC_Device_t"
.LASF105:
	.string	"ReadPatchTable"
.LASF83:
	.string	"HOST_READ_LENLO"
.LASF38:
	.string	"CDC_PARITY_Mark"
.LASF104:
	.string	"high_jmp_byte"
.LASF79:
	.string	"HOST_PROG_LENLO"
.LASF120:
	.string	"ReceivedByte"
.LASF0:
	.string	"signed char"
.LASF33:
	.string	"CDC_LINEENCODING_TwoStopBits"
.LASF168:
	.string	"main"
.LASF34:
	.string	"CDC_LineEncodingParity_t"
.LASF22:
	.string	"USB_Request_Header_t"
.LASF171:
	.string	"__iCliRetVal"
.LASF142:
	.string	"__ToDo"
.LASF43:
	.string	"udata"
.LASF99:
	.string	"heldBytes"
.LASF60:
	.string	"ParityType"
.LASF87:
	.string	"ResponsesToSwallow"
.LASF158:
	.string	"CDC_Device_ConfigureEndpoints"
.LASF85:
	.string	"HOST_READ_EOP"
.LASF155:
	.string	"wdt_disable"
.LASF62:
	.string	"ControlLineStates"
.LASF119:
	.string	"__vector_23"
.LASF118:
	.string	"EVENT_CDC_Device_ControLineStateChanged"
.LASF59:
	.string	"CharFormat"
.LASF137:
	.string	"Data"
.LASF144:
	.string	"Memtype"
	.ident	"GCC: (GNU) 7.3.0"
.global __do_copy_data
.global __do_clear_bss
