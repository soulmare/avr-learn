; PROG 2: CONVERTING PACKED BCD TO ASCII
; Convert four packed BCD bytes in program ROM to eight ASCII characters and
; place the result in SRAM. The SEND_TO_PORTB routine sends those characters
; to Port B when called.

#include <avr/io.h>

    .text
    .equ RAM_ADDR, 0x80

    .org 0
    LDI r16, hi8(RAMEND)
    OUT _SFR_IO_ADDR(SPH), r16
    LDI r16, lo8(RAMEND)
    OUT _SFR_IO_ADDR(SPL), r16             ; SP = RAMEND
    CALL BCD_ASCII_COV
HERE:
    RJMP HERE

;-----convert packed BCD to ASCII
BCD_ASCII_COV:
    LDI ZL, lo8(MYBYTE)
    LDI ZH, hi8(MYBYTE)                    ; Z = MYBYTE
    LDI XL, lo8(RAM_ADDR)
    LDI XH, hi8(RAM_ADDR)                  ; X = RAM_ADDR
    LDI r16, 4                             ; COUNTER = 4
L1:
    LPM r20, Z+                            ; load packed BCD byte and increment Z
    MOV r21, r20                           ; R21 = R20
    ANDI r21, 0x0F                         ; mask the upper nibble
    ORI r21, 0x30                          ; make it an ASCII
    ST X+, r21
    SWAP r20
    ANDI r20, 0x0F                         ; mask the upper nibble
    ORI r20, 0x30                          ; make it an ASCII
    ST X+, r20
    DEC r16                                ; decrement COUNTER
    BRNE L1                                ; loop while COUNTER is not zero
    RET                                    ; return

;-----send ASCII to Port B
SEND_TO_PORTB:
    LDI XH, hi8(RAM_ADDR)
    LDI XL, lo8(RAM_ADDR)                  ; X = RAM_ADDR
    LDI r16, 8                             ; COUNTER = 8
L2:
    LD r20, X+                             ; load next ASCII byte and increment X
    OUT _SFR_IO_ADDR(PORTB), r20           ; PORTB = R20
    DEC r16                                ; decrement counter
    BRNE L2                                ; loop while counter is not zero
    RET                                    ; return

MYBYTE:
    .byte 0x25, 0x67, 0x39, 0x52
