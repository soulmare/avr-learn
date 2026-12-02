; Assume the lower four bits of PORTB are connected to four switches.
;
; Write a program that reads those four bits and sends the corresponding
; ASCII character to PORTC:
;
;   PORTB (lower 4 bits)    PORTC (ASCII)
;   ---------------------    ------------
;   0000                     '0'
;   0001                     '1'
;   0010                     '2'
;   0011                     '3'
;   0100                     '4'
;   0101                     '5'
;   0110                     '6'
;   0111                     '7'
;   1000                     '8'
;   1001                     '9'
;   1010                     'A'
;   1011                     'B'
;   1100                     'C'
;   1101                     'D'
;   1110                     'E'
;   1111                     'F'
;
; Assume the program continuously monitors the switches.

#include <avr/io.h>

; make PORTC an output
LDI R16, 0xFF
OUT _SFR_IO_ADDR(DDRC), R16

; make D0-D3 of PORTB an input
IN R16, _SFR_IO_ADDR(DDRB)
ANDI R16, 0xF0                      
OUT _SFR_IO_ADDR(DDRB), R16

again:
    LDI ZL, lo8(table)
    LDI ZH, hi8(table)
    IN R17, _SFR_IO_ADDR(PINB) ; read PINB
    ANDI R17, 0x0F ; ignore PINB's D4-D7
    ADD ZL, R17 ; shift Z pointer to the corresponding index
    BRCC next
    INC ZH
next:
    LPM R16, Z ; load ASCII char from the lookup table
    OUT _SFR_IO_ADDR(PORTC), R16 ; send result to PORTC
    RJMP again

.org 0x200
table:
    .ascii "0123456789ABCDEF"
