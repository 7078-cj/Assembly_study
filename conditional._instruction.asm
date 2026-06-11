.global _start

_start:
    mov r0, #2
    mov r1, #4
    
    cmp r0,r1
    
    addlt r0, r0, #10  @ If r0 < r1, add 10 to r0
    addgt r1, r1, #20  @ If r0 > r1, add 20 to r1
    addeq r0, r0, #30  @ If r0 == r1, add 30 to r0
    
    movge r2, #1       @ If r0 >= r1, set r2 to 1
    movle r2, #0       @ If r0 <= r1, set r2 to 0
    moveq r2, #2       @ If r0 == r1, set r2 to 2

    sublt r3, r0, r1  @ If r0 < r1, set r3 to r0 - r1
    subgt r3, r1, r0  @ If r0 > r1, set r3 to r1 - r0
    subeq r3, r0, r1  @ If r0 == r1, set r3 to r0 - r1 (which will be 0)
    
