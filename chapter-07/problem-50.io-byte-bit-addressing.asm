; Write a program to set all bits of the PORTC I/O register HIGH
; using the following methods:
; 
; (a) Byte addressing
; 
; (b) Bit addressing

#include <avr/io.h>

; make PORTC output
OUT _SFR_IO_ADDR(DDRC), 0xFF

; byte addresing
OUT _SFR_IO_ADDR(PORTC), 0xFF

; bit addresing
SBI _SFR_IO_ADDR(PORTC), 0
SBI _SFR_IO_ADDR(PORTC), 1
SBI _SFR_IO_ADDR(PORTC), 2
SBI _SFR_IO_ADDR(PORTC), 3
SBI _SFR_IO_ADDR(PORTC), 4
SBI _SFR_IO_ADDR(PORTC), 5
SBI _SFR_IO_ADDR(PORTC), 6
; SBI _SFR_IO_ADDR(PORTC), 7 ; ATmega328P has no PC7
