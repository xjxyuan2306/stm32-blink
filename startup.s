/*
 * STM32F103C8T6 启动文件 (汇编)
 * 设置栈指针并跳转到 main
 */

.syntax unified
.cpu cortex-m3
.thumb

/* 栈顶地址 = SRAM 起始 + SRAM 大小 = 0x20000000 + 20KB */
.equ _estack, 0x20005000

/* 中断向量表 */
.section .isr_vector, "a", %progbits
.global __isr_vector
__isr_vector:
    .word _estack          /* 初始栈指针 */
    .word Reset_Handler    /* 复位处理 */
    .word NMI_Handler
    .word HardFault_Handler
    .word MemManage_Handler
    .word BusFault_Handler
    .word UsageFault_Handler
    .word 0
    .word 0
    .word 0
    .word 0
    .word SVC_Handler
    .word 0
    .word 0
    .word PendSV_Handler
    .word SysTick_Handler

/* 复位处理：跳转到 main */
.section .text.Reset_Handler
.global Reset_Handler
.type Reset_Handler, %function
Reset_Handler:
    bl main
    b .

/* 默认中断处理（死循环） */
.weak NMI_Handler
.weak HardFault_Handler
.weak MemManage_Handler
.weak BusFault_Handler
.weak UsageFault_Handler
.weak SVC_Handler
.weak PendSV_Handler
.weak SysTick_Handler

NMI_Handler:
HardFault_Handler:
MemManage_Handler:
BusFault_Handler:
UsageFault_Handler:
SVC_Handler:
PendSV_Handler:
SysTick_Handler:
    b .
