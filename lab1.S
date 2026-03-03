.syntax unified
.global lab1

lab1:
    push {lr}
    mov r0, #4
    mov r1, #1
    mov r2, #6
    bl main_funk
    pop {pc}

main_funk:
    push {r4, r5, lr}
    sub r4, r0, r1
    mov r3, #3
    mul r4, r4, r3
    mov r5, #1
    lsl r5, r5, r2
    add r0, r4, r5
    pop {r4, r5, pc}
