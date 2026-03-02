.section .data, "aw", @progbits
    .balign 4
    .type d0, %object
d0:
    .word 0x000A7325
    .balign 8
    .xword 0x6F57206F6C6C6548, 0x0000000021646C72
    .size d0, .-d0
.section .text, "ax", @progbits
    .global _start
    .type _start, %function
    .balign 4
_start:
    sub sp, sp, #0x20
    stp x29, x30, [sp]
    adrp x9, d0
    add x9, x9, #:lo12:d0
    ldr x10, [x9, #0x08]
    str x10, [sp, #0x10]
    ldr x10, [x9, #0x10]
    str x10, [sp, #0x18]
    mov x0, x9
    add x1, sp, #0x10
    bl printf
    ldp x29, x30, [sp], #0x20
    movz x0, #0x00
    movz x8, #93
    svc #0x00
    .size _start, .-_start