; Program 4: toggling Port B using macros
;------------------------------------------

#include <avr/io.h>

.macro LOADIO io_register, value
    LDI r20, \value
    OUT _SFR_IO_ADDR(\io_register), r20
.endm

;--------------------------time delay macro
.macro DELAY counter, value
    LDI \counter, \value
BACK\@:
    NOP
    NOP
    NOP
    NOP
    DEC \counter
    BRNE BACK\@
.endm

; GNU assembler uses BACK\@ to give each macro expansion a unique delay label.

;--------------------------program starts
    .org 0
    LOADIO DDRB, 0xFF                    ; make PORTB output
L1:
    LOADIO PORTB, 0x55                   ; PORTB = 0x55
    DELAY r18, 0x70                      ; delay
    LOADIO PORTB, 0xAA                   ; PB = 0xAA
    DELAY r18, 0x70                      ; delay
    RJMP L1
