; Write an AVR assembly program to:
; 1. Get the string "Hello, my fellow world citizens" from program ROM.
; 2. Calculate its 8-bit checksum.
; 3. Test the checksum for data errors.
#include <avr/io.h>

LDI ZL, lo8(MYDATA)
LDI ZH, hi8(MYDATA)
CLR R21 ; checksum holder

; Generate checksum
L1:
    LPM R20, Z+
    ADD R21, R20
    TST R20
    BRNE L1 ; loop until we're at \0

NEG R21 ; checksum in R21 is ready

; Test checksum
LDI ZL, lo8(MYDATA)
LDI ZH, hi8(MYDATA)
CLR R22 ; test result holder

L2:
    LPM R20, Z+
    ADD R22, R20
    TST R20
    BRNE L2 ; loop until we're at \0

ADD R22, R21 ; add checksum. should receive 0 in R22

here:
    RJMP here

.ORG 0x600
MYDATA:
    .ascii "Hello, my fellow world citizens"
    .byte 0
