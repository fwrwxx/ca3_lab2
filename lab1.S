.global lab1
.syntax unified
.thumb

.section .text

lab1:
    push {lr}
    
    mov r0, #2
    mov r1, #3
    mov r2, #4
    
    mul r3, r0, r1
    
    cmp r3, #10
    blo less_than
    
greater_or_equal:
    orr r4, r0, r1
    mul r5, r4, r2
    b end
    
less_than:
    mul r5, r3, r2
    
end:
    pop {pc}
