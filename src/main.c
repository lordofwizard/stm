#include "stm32f10x.h"

void delay(volatile uint32_t s) {
    for(; s>0; s--);
}

int main(void) {
    // Enable GPIOC clock (LED pin on PC13)
    RCC->APB2ENR |= RCC_APB2ENR_IOPCEN;

    // Configure PC13 as push-pull output (2 MHz)
    GPIOC->CRH &= ~(GPIO_CRH_MODE13 | GPIO_CRH_CNF13);
    GPIOC->CRH |= GPIO_CRH_MODE13_1; // Output mode, max speed 2 MHz

    while(1) {
        GPIOC->ODR ^= (1 << 13); // Toggle LED
        delay(10000000);
    }
}

