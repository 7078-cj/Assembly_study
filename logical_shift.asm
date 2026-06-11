.global _start
_start:
    mov r0, #10
    mov r1, r0, lsr #1  @ Logical shift right by 1 (divide by 2)
    mov r2, r0, lsl #1  @ Logical shift left by 1 (multiply by 2)
    mov r7, #1          @ syscall: exit
    mov r0, #0
    mov r1, #0          @ Clear r1 to avoid unintended side effects
    mov r2, #0          @ Clear r2 to avoid unintended side effects
    mov r3, #0          @ Clear r3 to avoid unintended side effects
    svc 0               @ syscall
