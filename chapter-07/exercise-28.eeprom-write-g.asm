; Write an AVR program to store 'G' into location 0x005F of EEPROM.
;
; ATmega328P uses EEPE/EEMPE for the EEPROM write-enable bits; these are the
; GNU avr/io.h names corresponding to the book's EEWE/EEMWE names.

#include <avr/io.h>

    .text
    .org 0

WAIT:
    SBIC _SFR_IO_ADDR(EECR), EEPE       ; wait for last write to finish; check EEPE to see if last write is finished
    RJMP WAIT                           ; wait more
    LDI r18, 0                          ; load high byte of address to R18
    LDI r17, 0x5F                       ; load low byte of address to R17
    OUT _SFR_IO_ADDR(EEARH), r18        ; load high byte of address to EEARH
    OUT _SFR_IO_ADDR(EEARL), r17        ; load low byte of address to EEARL
    LDI r16, 'G'                        ; load 'G' to R16
    OUT _SFR_IO_ADDR(EEDR), r16         ; load R16 to EEPROM Data Register
    SBI _SFR_IO_ADDR(EECR), EEMPE       ; set Master Write Enable to one
    SBI _SFR_IO_ADDR(EECR), EEPE        ; set Write Enable to one

WAIT_EEPROM:
    SBIC _SFR_IO_ADDR(EECR), EEPE
    RJMP WAIT_EEPROM

HERE:
    RJMP HERE                          ; stay here forever
