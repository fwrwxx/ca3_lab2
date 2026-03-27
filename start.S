.syntax unified
.cpu cortex-m4
.thumb

.section .text
.global vtable
.global __hard_reset__

.extern __stack_start

.type vtable, %object
.type __hard_reset__, %function

vtable:
    .word __stack_start
    .word __hard_reset__ + 1
    .word 0  /* NMI */
    .word 0  /* HardFault */
    .word 0  /* MemManage */
    .word 0  /* BusFault */
    .word 0  /* UsageFault */
    .word 0  /* Reserved */
    .word 0  /* Reserved */
    .word 0  /* Reserved */
    .word 0  /* Reserved */
    .word 0  /* SVCall */
    .word 0  /* DebugMonitor */
    .word 0  /* Reserved */
    .word 0  /* PendSV */
    .word 0  /* SysTick */
    /* Заповнюємо до 16 векторів мінімум */
    .rept 16
    .word 0
    .endr
.size vtable, .-vtable

__hard_reset__:
    bl lab1
_loop:
    b _loop
.size __hard_reset__, .-__hard_reset__
