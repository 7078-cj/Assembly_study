.global _start
_start:

    ldr r0, =list
    ldr r1,[r0]
    ldr r2,[r0, #4]
    ldr r3,[r0, #8]



.data
list:
    .word 1, 2, 3, 4, 5