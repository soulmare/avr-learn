; Write an AVR assembly program to convert
; a series of ASCII numbers to packed BCD.
; Assume that the ASCII data is located in ROM locations
; starting at $300. Place the BCD data in RAM locations
; starting at $100.

#include <avr/io.h>

    .text
    .org 0

    ; ROM source location
    LDI ZH, hi8(MYDATA)
    LDI ZL, lo8(MYDATA)
    ; RAM target location
    LDI XH, hi8(0x100)
    LDI XL, lo8(0x100)

    CLR R22
    CLR R23 ; input ASCII char counter

L1:
    LPM R20, Z+
    MOV R21, R20
    ANDI R21, 0x0F   ; convert ASCII to half-BCD
    OR R22, R21      ; join nibble to the current BCD result
    SBRS R23, 0      ; skip if we're at the 2nd nibble
    SWAP R22         ; swap current BCD result
    SBRS R23, 0      ; skip if we're at the 2nd nibble
    RJMP over
    ST X+, R22       ; push current BCD result to RAM
    CLR R22          ; and clear current BCD result
over:
    INC R23
    TST R20
    BRNE L1 ; loop until we're at char \0

HERE:
    RJMP HERE ; loop forever

.ORG 0x300
MYDATA:
    .ASCII "87675649"
    .BYTE 0