; Write a program to read the MYDATA message from ROM
; and place it in data RAM starting at 0x160. On the ATmega328P, SRAM starts
; at data-memory address 0x100; this is the ATmega32 book's 0x60 SRAM offset.
#include <avr/io.h>

.equ RAM_TARGET, 0x160

LDI ZL, lo8(MYDATA)
LDI ZH, hi8(MYDATA)
LDI XL, lo8(RAM_TARGET)
LDI XH, hi8(RAM_TARGET)

L1:
    LPM R20, Z+
    ST X+, R20
    TST R20
    BRNE L1

here:
    RJMP here

.ORG 0x600
MYDATA:
    .ascii "1-800-999-9999"
    .byte 0
