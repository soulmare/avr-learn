; Write a program to copy 10 bytes of data
; starting at RAM address $100 to EEPROM locations starting at $10.

#include <avr/io.h>

    .text
    .org 0

    LDI XL, 0x00              ; the low byte of the source address
    LDI XH, 0x01              ; the high byte of the source address
    LDI R19, 10               ; bytes counter
    LDI R18, 0                ; load high byte of EEPROM address to R18
    LDI R17, 0x10             ; load low byte of EEPROM address to R17

WAIT:
    SBIC _SFR_IO_ADDR(EECR), EEPE       ; wait for last write to finish; check EEPE to see if last write is finished
    RJMP WAIT                           ; wait more
    OUT _SFR_IO_ADDR(EEARH), R18        ; load high byte of address to EEARH
    OUT _SFR_IO_ADDR(EEARL), R17        ; load low byte of address to EEARL
    LD R16, X+                          ; load data to R16
    OUT _SFR_IO_ADDR(EEDR), R16         ; load R16 to EEPROM Data Register
    SBI _SFR_IO_ADDR(EECR), EEMPE       ; set Master Write Enable to one
    SBI _SFR_IO_ADDR(EECR), EEPE        ; set Write Enable to one
    INC R17
    DEC R19
    BRNE WAIT

WAIT_EEPROM:
    SBIC _SFR_IO_ADDR(EECR), EEPE
    RJMP WAIT_EEPROM

HERE:
    RJMP HERE                          ; stay here forever
