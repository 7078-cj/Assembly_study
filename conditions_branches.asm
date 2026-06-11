.global _start
_start:
    mov r0, #3
    mov r1, #2
    
    cmp r0,r1 
    
    bgt greater
    blt less
    beq equal
    
    bal default


greater:
    mov r2, #1

less:
    mov r2, #2

equal:
    mov r2, #3

default:
    mov r2, #4
