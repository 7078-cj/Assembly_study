.global _start


_start:
    mov r0, #1
    ldr r1, =list @array of words
    mov r2, [r1]
    mov r3, #0 @length of word
    b find_len




loop:
    ldr r2, [r1], #4
    b find_len

find_len:
    ldrb r4, [r2], #1
    cmp r4, #0
    beq print
    add r3, r3, #1
    b find_len

print:
    mov r7, #4
    svc 0
    b loop
    

end:


.data
list:
    .word str1, str2, str3, str4

str1: .asciz "Hello\n"
str2: .asciz "World\n"
str3: .asciz "ARM\n"
str4: .asciz "Assembly\n"