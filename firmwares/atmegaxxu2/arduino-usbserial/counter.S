.equ EECR,  0x1F
.equ EEDR,  0x20
.equ EEARL, 0x21
.equ EEARH, 0x22

.equ EERE,  0
.equ EEPE,  1
.equ EEMPE, 2

.equ COUNT_ADDR, 1

CounterStub:
WaitBusy1:
    sbic EECR, EEPE
    rjmp WaitBusy1

    ldi  r25, COUNT_ADDR
    out  EEARL, r25
    clr  r25
    out  EEARH, r25
    sbi  EECR, EERE
    in   r24, EEDR

    cpi  r24, 0xFF
    brne CheckLimit
    clr  r24

CheckLimit:
    cpi  r24, 5
    brlo DoIncrement
    rjmp Hang

DoIncrement:
    inc  r24

WaitBusy2:
    sbic EECR, EEPE
    rjmp WaitBusy2

    ldi  r25, COUNT_ADDR
    out  EEARL, r25
    clr  r25
    out  EEARH, r25
    out  EEDR, r24
    sbi  EECR, EEMPE
    sbi  EECR, EEPE

    jmp  0x002E

Hang:
    nop
    nop
    rjmp Hang
