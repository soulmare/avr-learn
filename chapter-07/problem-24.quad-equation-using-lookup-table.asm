; Write a program to calculate:
; y = x^2 + 2x + 5
; where x is between 0 and 9.
; Store the result in a register.
#include <avr/io.h>

.equ X, 3 ; the input X value

LDI ZL, lo8(table)
LDI ZH, hi8(table)

LDI R17, X
ADD ZL, R17 ; shift Z pointer to the index X
BRCC next
INC ZH
next:
    LPM R16, Z
    ADD R16, R17
    ADD R16, R17
    LDI R17, 5
    ADD R16, R17 ; result is in R16 now

here:
    RJMP here

.org 0x200
table:
    .byte 0x0, 0x1, 0x4, 0x9, 0x10, 0x19, 0x24, 0x31, 0x40, 0x51
