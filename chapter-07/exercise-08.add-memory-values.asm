; Assume data memory locations $240-$243 contain the following hex data:
; $240 = $7D, $241 = $EB, $242 = $C5, and $243 = $5B.
; Add them together and place the result in locations $220 and $221.

#include <avr/io.h>

    .text
    .org 0

    .equ L_BYTE, 0x220       ; RAM location for the low byte
    .equ H_BYTE, 0x221       ; RAM location for the high byte

; Set up the required data before the main addition code starts.
    LDI r16, 0x7D
    STS 0x240, r16            ; store $7D at location $240
    LDI r16, 0xEB
    STS 0x241, r16            ; store $EB at location $241
    LDI r16, 0xC5
    STS 0x242, r16            ; store $C5 at location $242
    LDI r16, 0x5B
    STS 0x243, r16            ; store $5B at location $243

    LDI r16, 4                ; counter = 4
    LDI r20, 0                ; R20 holds the low byte of the result
    LDI r21, 0                ; R21 holds the high byte of the result
    LDI XL, 0x40              ; the low byte of X = $40
    LDI XH, 0x02              ; the high byte of X = $02

L1:
    LD r22, X+                ; read contents of location where X points to
    ADD r20, r22               ; add the value to the low byte of the result
    BRCC L2                   ; branch if C = 0
    INC r21                   ; increment the high byte on carry

L2:
    DEC r16                   ; decrement counter
    BRNE L1                   ; loop until counter is zero
    STS L_BYTE, r20           ; store the low byte of the result in $220
    STS H_BYTE, r21           ; store the high byte of the result in $221

HERE:
    JMP HERE                  ; stay here forever
