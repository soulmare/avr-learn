; Copy a block of 5 bytes of data from data memory locations starting at $130
; to RAM locations starting at $60.

#include <avr/io.h>

    .text
    .org 0

    LDI r16, 5                ; R16 = 5 (counter value)
    LDI XL, 0x30              ; the low byte of the source address = $30
    LDI XH, 0x01              ; the high byte of the source address = $01
    LDI YL, 0x60              ; the low byte of the destination address = $60
    LDI YH, 0x00              ; the high byte of the destination address = $00

L1:
    LD r20, X+                ; read the byte where X points to
    ST Y+, r20                ; store r20 where Y points to
    DEC r16                   ; decrement counter
    BRNE L1                   ; loop until counter = zero

HERE:
    JMP HERE                  ; stay here forever
