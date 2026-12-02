; Write an AVR Assembly program to generate a square wave
; with a 75% duty cycle on pin PB5.

#include <avr/io.h>

; make PB5 an output
SBI _SFR_IO_ADDR(DDRB), 5

again:
    CBI _SFR_IO_ADDR(PORTB), 5 ; 2 cycles LOW
    SBI _SFR_IO_ADDR(PORTB), 5 ; 2 cycles
    NOP ; 1 cycle
    NOP ; 1 cycle
    RJMP again ; 2 cycles - total 6 cycles HIGH
