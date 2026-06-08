.global _start

.section .data
msg: .asciz "Hello, ARM!\n"

.section .text
_start:
    mov r7, #4          @ syscall: write
    mov r0, #1          @ stdout
    ldr r1, =msg        @ message
    mov r2, #12         @ length
    svc 0               @ syscall

    mov r7, #1          @ syscall: exit
    mov r0, #0
    svc 0