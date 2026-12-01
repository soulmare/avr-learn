; PROG 1: CHECKSUM
; Copy four option bytes from EEPROM to SRAM, test their checksum, initialize
; the options from program ROM when the data is corrupted, then recalculate
; and store the checksum and options back into EEPROM.
;
; ATmega328P uses EEPE/EEMPE for the EEPROM write-enable bits; these are the
; GNU avr/io.h names corresponding to the book's EEWE/EEMWE names.

#include <avr/io.h>

    .text
    .equ OPTION_SIZE, 0x4
    .equ RAM_OPTIONS, 0x100

;-------------main program
    .org 0
    LDI r16, hi8(RAMEND)
    OUT _SFR_IO_ADDR(SPH), r16
    LDI r16, lo8(RAMEND)
    OUT _SFR_IO_ADDR(SPL), r16             ; SP points to RAMEND
    RCALL LOAD_OPTIONS                     ; load options
    RCALL TEST_CHKSUM                      ; test checksum
    TST r20
    BREQ L1                                ; if data is not corrupted go to L1
L1:
    RCALL INIT_OPTIONS                     ; initialize options
; Here you can use the options
    RCALL CAL_CHKSUM
    RCALL STORE_OPTIONS                    ; storing options in EEPROM
HERE:
    RJMP HERE

;-----Load R20 with contents of location X of EEPROM
LOAD_FROM_EEPROM:
    SBIC _SFR_IO_ADDR(EECR), EEPE
    RJMP LOAD_FROM_EEPROM                 ; wait while EEPROM is busy
    OUT _SFR_IO_ADDR(EEARH), XH
    OUT _SFR_IO_ADDR(EEARL), XL            ; EEAR = X
    SBI _SFR_IO_ADDR(EECR), EERE           ; set Read Enable to one
    IN r20, _SFR_IO_ADDR(EEDR)             ; load EEPROM Data Register to R20
    RET

;-----Store R20 into location X of EEPROM
STORE_IN_EEPROM:
    SBIC _SFR_IO_ADDR(EECR), EEPE
    RJMP STORE_IN_EEPROM                  ; wait while EEPROM is busy
    OUT _SFR_IO_ADDR(EEARH), XH
    OUT _SFR_IO_ADDR(EEARL), XL            ; EEAR = X
    OUT _SFR_IO_ADDR(EEDR), r20
    SBI _SFR_IO_ADDR(EECR), EEMPE          ; set Master Write Enable to one
    SBI _SFR_IO_ADDR(EECR), EEPE           ; write EEDR into EEPROM
    RET

;-----copying the data from EEPROM to internal SRAM
LOAD_OPTIONS:
    LDI XL, lo8(E_OPTIONS)
    LDI XH, hi8(E_OPTIONS)                 ; X points to E_OPTIONS
    LDI YL, lo8(RAM_OPTIONS)
    LDI YH, hi8(RAM_OPTIONS)               ; Y points to RAM_OPTIONS
    LDI r16, OPTION_SIZE+1                 ; COUNTER = OPTION_SIZE+1
LL1:
    CALL LOAD_FROM_EEPROM                  ; load R20 with EEPROM loc X
    ST Y+, r20                             ; store R20 in RAM loc Y
    INC XL                                 ; increment XL
    BRNE LL2                               ; if not carry go to LL2
    INC XH
LL2:
    DEC r16                                ; decrement COUNTER
    BRNE LL1                               ; if COUNTER not zero go to LL1
    RET                                    ; return

;-------copying data from code ROM to data RAM
INIT_OPTIONS:
    LDI ZL, lo8(FLASH_OPTIONS)
    LDI ZH, hi8(FLASH_OPTIONS)              ; Z points to FLASH_OPTIONS
    LDI YL, lo8(RAM_OPTIONS)
    LDI YH, hi8(RAM_OPTIONS)                ; Y points to RAM_OPTIONS
    LDI r16, OPTION_SIZE                    ; COUNTER = OPTION_SIZE
H1:
    LPM r18, Z+                             ; load R18 with program mem. location Z
    ST Y+, r18                              ; store R18 in loc Y of RAM
    DEC r16                                 ; decrement COUNTER
    BRNE H1                                 ; if COUNTER is not zero go to H1
    RET                                     ; return

;-------calculating checksum byte
CAL_CHKSUM:
    LDI YL, lo8(RAM_OPTIONS)
    LDI YH, hi8(RAM_OPTIONS)                ; Y points to RAM_OPTIONS
    LDI r16, OPTION_SIZE                    ; COUNTER = OPTION_SIZE
    LDI r20, 0                              ; SUM = 0
CL1:
    LD r17, Y+                              ; load R17 with contents of loc Y
    ADD r20, r17                            ; SUM = SUM + R17
    DEC r16                                 ; decrement COUNTER
    BRNE CL1                                ; if COUNTER is not zero go to CL1
    NEG r20                                 ; two's complement SUM
    ST Y, r20                               ; store checksum in loc Y of RAM
    RET                                     ; return

;-------testing checksum byte
TEST_CHKSUM:
    LDI YL, lo8(RAM_OPTIONS)
    LDI YH, hi8(RAM_OPTIONS)                ; Y points to RAM_OPTIONS
    LDI r16, OPTION_SIZE+1
    LDI r20, 0                              ; SUM = 0
TL1:
    LD r17, Y+                              ; load R17 with contents of loc Y
    ADD r20, r17                            ; SUM = SUM + R17
    DEC r16                                 ; decrement COUNTER
    BRNE TL1                                ; loop while COUNTER is not zero
    RET

;-----copying the data from internal SRAM to EEPROM
STORE_OPTIONS:
    LDI XL, lo8(E_OPTIONS)
    LDI XH, hi8(E_OPTIONS)                  ; X points to E_OPTIONS
    LDI YL, lo8(RAM_OPTIONS)
    LDI YH, hi8(RAM_OPTIONS)                ; Y points to RAM_OPTIONS
    LDI r16, OPTION_SIZE+1                  ; COUNTER = OPTION_SIZE+1
SL1:
    LD r20, Y+
    CALL STORE_IN_EEPROM                    ; store R20 in loc X
    INC XL                                 ; increment XL
    BRNE SL2                               ; if not carry go to SL2
    INC XH
SL2:
    DEC r16                                ; decrement COUNTER
    BRNE SL1                               ; loop while COUNTER is not zero
    RET                                    ; return

;-------initial values in program ROM
FLASH_OPTIONS:
    .byte 0x25, 0x62, 0x3F, 0x52

;-------EEPROM
    .section .eeprom
    .org 0
E_OPTIONS:
    .byte 0x25, 0x62, 0x3F, 0x52
