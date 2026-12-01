; Write a program that counts how many times a system has been powered up.
;
; The ATmega328P uses EEPE/EEMPE for the EEPROM write-enable bits; these are
; the GNU avr/io.h names corresponding to the book's EEWE/EEMWE names.

#include <avr/io.h>

    .text
    .org 0

    LDI r20, hi8(RAMEND)
    OUT _SFR_IO_ADDR(SPH), r20          ; initialize stack pointer
    LDI r20, lo8(RAMEND)
    OUT _SFR_IO_ADDR(SPL), r20
    LDI r27, hi8(COUNTER)
    LDI r26, lo8(COUNTER)               ; X points to COUNTER
    CALL LOAD_FROM_EEPROM               ; load R20 with value of COUNTER
    INC r20                             ; increment R20
    CALL STORE_IN_EEPROM                ; store R20 in EEPROM

HERE:
    RJMP HERE

;-----Load R20 with contents of location X of EEPROM
LOAD_FROM_EEPROM:
    SBIC _SFR_IO_ADDR(EECR), EEPE       ; wait while EEPROM is busy
    RJMP LOAD_FROM_EEPROM
    OUT _SFR_IO_ADDR(EEARH), r27        ; EEAR = X
    OUT _SFR_IO_ADDR(EEARL), r26
    SBI _SFR_IO_ADDR(EECR), EERE        ; set Read Enable to one
    IN r20, _SFR_IO_ADDR(EEDR)          ; load EEPROM Data Register to R20
    RET

;-----Store R20 into location X of EEPROM
STORE_IN_EEPROM:
    SBIC _SFR_IO_ADDR(EECR), EEPE       ; wait while EEPROM is busy
    RJMP STORE_IN_EEPROM
    OUT _SFR_IO_ADDR(EEARH), r27        ; EEAR = X
    OUT _SFR_IO_ADDR(EEARL), r26
    OUT _SFR_IO_ADDR(EEDR), r20
    SBI _SFR_IO_ADDR(EECR), EEMPE       ; set Master Write Enable to one
    SBI _SFR_IO_ADDR(EECR), EEPE        ; write EEDR into EEPROM
    RET

;-------EEPROM
    .section .eeprom
    .org 0
COUNTER:
    .byte 0
