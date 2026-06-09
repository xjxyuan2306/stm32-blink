/*
 * STM32F103C8T6 LED 闪烁 (裸机)
 * PC13 板载 LED，低电平点亮
 */

#include <stdint.h>

/* RCC 时钟控制寄存器 */
#define RCC_APB2ENR  (*(volatile uint32_t *)0x40021018)

/* GPIOC 寄存器 */
#define GPIOC_CRH    (*(volatile uint32_t *)0x40011004)
#define GPIOC_ODR    (*(volatile uint32_t *)0x4001100C)

/* 简易延时 */
static void delay(volatile uint32_t count) {
    while (count--) {
        __asm__("nop");
    }
}

int main(void) {
    /* 使能 GPIOC 时钟 (APB2 bit 4) */
    RCC_APB2ENR |= (1 << 4);

    /* 配置 PC13 为推挽输出，50MHz
     * CRH 寄存器，pin 13 对应 CNF13[1:0] 和 MODE13[1:0] (bit 20-23)
     * MODE13 = 0b11 (50MHz 输出)，CNF13 = 0b00 (推挽) */
    GPIOC_CRH &= ~(0xF << 20);  /* 清除 PC13 配置位 */
    GPIOC_CRH |=  (0x3 << 20);  /* 设置为 50MHz 推挽输出 */

    /* 主循环：闪烁 LED */
    while (1) {
        GPIOC_ODR &= ~(1 << 13);  /* PC13 低电平，LED 亮 */
        delay(500000);
        GPIOC_ODR |=  (1 << 13);  /* PC13 高电平，LED 灭 */
        delay(500000);
    }
}
