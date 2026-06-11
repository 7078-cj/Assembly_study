.global _start
.equ endlist, 10

_start:
    ldr r0, =list
    ldr r3, =endlist
    ldr r1, [r0]     @ Load the first element of the list into r1
    add r2, r2,r1

loop:
    add r0, r0, #4   @ Move to the next element in the list
    cmp r0, r3      @ Compare the current address with the end address
    bge end          @ If we've reached the end of the list, branch to end
    ldr r1, [r0]     @ Load the next element of the list into r1
    add r2, r2, r1   @ Add the current element to the sum in r2
    b loop           @ Branch back to the beginning of the loop

end:
    mov r7, #1       @ syscall: exit
    svc 0            @ call kernel


    
.data
list:
    .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
