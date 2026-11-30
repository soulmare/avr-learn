; Add the multibyte numbers stored in locations $130-$133 and $150-$153,
; and save the result in locations $160-$163.
; $C7659812 + $2978742A = $F0DE0C3C

#include <avr/io.h>

    .text
    .org 0

; Store the operands in little-endian order.
    LDI r16, 0x12
    STS 0x130, r16            ; store the low byte of $C7659812
    LDI r16, 0x98
    STS 0x131, r16
    LDI r16, 0x65
    STS 0x132, r16
    LDI r16, 0xC7
    STS 0x133, r16            ; store the high byte of $C7659812

    LDI r16, 0x2A
    STS 0x150, r16            ; store the low byte of $2978742A
    LDI r16, 0x74
    STS 0x151, r16
    LDI r16, 0x78
    STS 0x152, r16
    LDI r16, 0x29
    STS 0x153, r16            ; store the high byte of $2978742A

    LDI r16, 4                ; R16 = 4 (counter value)
    LDI XL, 0x30              ; load pointer. X = $130
    LDI XH, 0x01
    LDI YL, 0x50              ; load pointer. Y = $150
    LDI YH, 0x01
    LDI ZL, 0x60              ; load pointer. Z = $160
    LDI ZH, 0x01
    CLC                       ; clear carry

L1:
    LD r18, X+                ; copy memory to r18 and increment X
    LD r19, Y+                ; copy memory to r19 and increment Y
    ADC r18, r19              ; r18 = r18 + r19 + carry
    ST Z+, r18                ; store r18 in memory and increment Z
    DEC r16                   ; decrement r16 (counter)
    BRNE L1                   ; loop until counter = zero

HERE:
    JMP HERE                  ; stay here forever
