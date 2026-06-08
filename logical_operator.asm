.global _start
_start:
    mov r0, #0xFF
    mov r1, #22
    and r2, r0, r1
    orr r3, r0, r1
    eor r4, r0, r1
    mvn r5, r0