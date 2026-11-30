; Assume that ROM space starting at $100 contains the message
; "The Promise of World Peace". Bring this message into the CPU one byte at
; a time and place the bytes in RAM locations starting at $140.

#include <avr/io.h>

    .text
    .equ RAM_BUF, 0x140
    .org 0
                            ; burn into ROM starting at 0
    LDI r20, 0xFF
    OUT _SFR_IO_ADDR(DDRB), r20        ; make PB an output
    LDI ZH, hi8(MYDATA)                ; ZH = high byte of addr.
    LDI ZL, lo8(MYDATA)                ; ZL = low byte of addr.
    LDI XH, hi8(RAM_BUF)               ; XH = $1, high byte of RAM addr.
    LDI XL, lo8(RAM_BUF)               ; XL = $40, low byte of RAM addr.

L1:
    LPM r20, Z+                        ; bring in next byte and increment Z
    CPI r20, 0                         ; compare r20 with 0
    BREQ HERE                          ; branch if end of string
    ST X+, r20                         ; store r20 in RAM and increment X
    RJMP L1                            ; repeat

HERE:
    RJMP HERE                          ; stay here forever

;---------------------message
    .org 0x100
                            ; data burned starting at 0x100
MYDATA:
    .ascii "The Promise of World Peace"
    .byte 0                            ; notice null
