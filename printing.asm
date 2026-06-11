.global _start

_start:
    mov r0, #1
    ldr r1, =message
    ldr r2, =len
    mov r7, #4
    svc 0

    mov r7, #1
    svc 0

.data
message:
    .asciz "Hello, World!\n"
len = .-message