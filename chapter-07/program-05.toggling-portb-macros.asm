; Program 5: toggling Port B using macros

#include <avr/io.h>
; get macros from macro file
#include "program-05.mymacro1.mac"

;----------------------------program starts
    .org 0
    LOADIO DDRB, 0xFF
L1:
    LOADIO PORTB, 0x55
    DELAY r18, 0x70
    LOADIO PORTB, 0xAA
    DELAY r18, 0x70
    RJMP L1
