.global _start

_start:
    mov r0, #1
    mov r1, #3
    push {r0, r1}  @ Preserve r0 and r1 on the stack before calling get_value
    bl get_value
    pop {r2,r0, r1}   @ Restore r0 and r1 from the stack after get_value returns
    b end

get_value:
    mov r0, #5
    mov, r1, #7
    add r2, r0, r1  @ r2 = r0 + r1
    push {r2}      @ Preserve r2 on the stack before returning
    bx lr          @ Return from the function

end:
    mov r7, #1      @ syscall: exit