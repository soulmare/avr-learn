; Write an AVR program to read the content of location 0x005F of EEPROM into
; PORTB.
;
; ATmega328P uses EEPE for the EEPROM write-in-progress bit; this is the GNU
; avr/io.h name corresponding to the book's EEWE name.

#include <avr/io.h>

    .text
    .org 0

    LDI r16, 0xFF                      ; make PORTB an output
    OUT _SFR_IO_ADDR(DDRB), r16

WAIT:
    SBIC _SFR_IO_ADDR(EECR), EEPE      ; wait for last write to finish; check EEPE to see if last write is finished
    RJMP WAIT                           ; wait more
    LDI r18, 0                          ; load high byte of address to R18
    LDI r17, 0x5F                       ; load low byte of address to R17
    OUT _SFR_IO_ADDR(EEARH), r18       ; load high byte of address to EEARH
    OUT _SFR_IO_ADDR(EEARL), r17       ; load low byte of address to EEARL
    SBI _SFR_IO_ADDR(EECR), EERE       ; set Read Enable to one
    IN r16, _SFR_IO_ADDR(EEDR)         ; load EEPROM Data Register to R16
    OUT _SFR_IO_ADDR(PORTB), r16       ; output R16 to PORTB

HERE:
    RJMP HERE                          ; stay here forever
