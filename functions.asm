.global _start

_start:
    mov r0, #1
    mov r1, #3
    bl add2 @ Call the add2 function to add r0 and r1, result will be in r2


add2:
    add r2, r0, r1  @ r2 = r0 + r1
    bx lr          @ Return from the function