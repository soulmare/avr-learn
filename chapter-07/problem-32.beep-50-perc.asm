; Write a program to monitor PB4. When it goes HIGH,
; generate a sound (square wave with 50% duty cycle) on pin PB7.

#include <avr/io.h>

; make PB4 an input
CBI _SFR_IO_ADDR(DDRB), 4
; make PB7 an output
SBI _SFR_IO_ADDR(DDRB), 7

again:
    SBIS _SFR_IO_ADDR(PINB), 4 ; skip if PB4 is high
    RJMP again
    CBI _SFR_IO_ADDR(PORTB), 7 ; 2 cycles LOW
    NOP ; 1 cycle LOW
    NOP ; 1 cycle LOW
    NOP ; 1 cycle LOW
    SBI _SFR_IO_ADDR(PORTB), 7 ; 2 cycles HIGH
    RJMP again ; 2 cycles HIGH
