.syntax unified
.cpu cortex-m3
.thumb

.global Reset_Handler

/* Vector Table */
.section .isr_vector,"a",%progbits
.type g_pfnVectors, %object
.size g_pfnVectors, .-g_pfnVectors

g_pfnVectors:
    .word _estack              /* Initial stack pointer */
    .word Reset_Handler        /* Reset Handler */
    .word NMI_Handler          /* NMI Handler */
    .word HardFault_Handler    /* Hard Fault Handler */
    .word MemManage_Handler    /* MPU Fault Handler */
    .word BusFault_Handler     /* Bus Fault Handler */
    .word UsageFault_Handler   /* Usage Fault Handler */
    .word 0                    /* Reserved */
    .word 0                    /* Reserved */
    .word 0                    /* Reserved */
    .word 0                    /* Reserved */
    .word SVC_Handler          /* SVCall Handler */
    .word DebugMon_Handler     /* Debug Monitor Handler */
    .word 0                    /* Reserved */
    .word PendSV_Handler       /* PendSV Handler */
    .word SysTick_Handler      /* SysTick Handler */

    /* External Interrupts - fill with Default_Handler for now */
    .word Default_Handler      /* Window WatchDog */
    .word Default_Handler      /* PVD through EXTI Line detection */
    .word Default_Handler      /* Tamper */
    .word Default_Handler      /* RTC */
    .word Default_Handler      /* FLASH */
    .word Default_Handler      /* RCC */
    .word Default_Handler      /* EXTI Line0 */
    .word Default_Handler      /* EXTI Line1 */
    .word Default_Handler      /* EXTI Line2 */
    .word Default_Handler      /* EXTI Line3 */
    .word Default_Handler      /* EXTI Line4 */
    .word Default_Handler      /* DMA1 Channel 1 */
    .word Default_Handler      /* DMA1 Channel 2 */
    .word Default_Handler      /* DMA1 Channel 3 */
    .word Default_Handler      /* DMA1 Channel 4 */
    .word Default_Handler      /* DMA1 Channel 5 */
    .word Default_Handler      /* DMA1 Channel 6 */
    .word Default_Handler      /* DMA1 Channel 7 */
    .word Default_Handler      /* ADC1, ADC2 */
    .word Default_Handler      /* USB High Priority or CAN1 TX */
    .word Default_Handler      /* USB Low Priority or CAN1 RX0 */
    .word Default_Handler      /* CAN1 RX1 */
    .word Default_Handler      /* CAN1 SCE */
    .word Default_Handler      /* External Line[9:5] */
    .word Default_Handler      /* TIM1 Break */
    .word Default_Handler      /* TIM1 Update */
    .word Default_Handler      /* TIM1 Trigger and Communication */
    .word Default_Handler      /* TIM1 Capture Compare */
    .word Default_Handler      /* TIM2 */
    .word Default_Handler      /* TIM3 */
    .word Default_Handler      /* TIM4 */
    .word Default_Handler      /* I2C1 Event */
    .word Default_Handler      /* I2C1 Error */
    .word Default_Handler      /* I2C2 Event */
    .word Default_Handler      /* I2C2 Error */
    .word Default_Handler      /* SPI1 */
    .word Default_Handler      /* SPI2 */
    .word Default_Handler      /* USART1 */
    .word Default_Handler      /* USART2 */
    .word Default_Handler      /* USART3 */
    .word Default_Handler      /* External Line[15:10] */
    .word Default_Handler      /* RTC Alarm through EXTI Line */
    .word Default_Handler      /* USB Wakeup from suspend */

/* Reset Handler */
.section .text.Reset_Handler
.weak Reset_Handler
.type Reset_Handler, %function
Reset_Handler:
    /* Copy data from flash to RAM */
    ldr r0, =_sdata
    ldr r1, =_edata
    ldr r2, =_sidata
    movs r3, #0
    b LoopCopyDataInit

CopyDataInit:
    ldr r4, [r2, r3]
    str r4, [r0, r3]
    adds r3, r3, #4

LoopCopyDataInit:
    adds r4, r0, r3
    cmp r4, r1
    bcc CopyDataInit

    /* Zero fill the bss segment */
    ldr r2, =_sbss
    ldr r4, =_ebss
    movs r3, #0
    b LoopFillZerobss

FillZerobss:
    str r3, [r2]
    adds r2, r2, #4

LoopFillZerobss:
    cmp r2, r4
    bcc FillZerobss

    /* Call SystemInit function */
    bl SystemInit
    /* Call main */
    bl main

LoopForever:
    b LoopForever

.size Reset_Handler, .-Reset_Handler

/* Default interrupt handler */
.section .text.Default_Handler,"ax",%progbits
Default_Handler:
Infinite_Loop:
    b Infinite_Loop
.size Default_Handler, .-Default_Handler

/* Weak aliases for exception handlers */
.weak NMI_Handler
.thumb_set NMI_Handler,Default_Handler

.weak HardFault_Handler
.thumb_set HardFault_Handler,Default_Handler

.weak MemManage_Handler
.thumb_set MemManage_Handler,Default_Handler

.weak BusFault_Handler
.thumb_set BusFault_Handler,Default_Handler

.weak UsageFault_Handler
.thumb_set UsageFault_Handler,Default_Handler

.weak SVC_Handler
.thumb_set SVC_Handler,Default_Handler

.weak DebugMon_Handler
.thumb_set DebugMon_Handler,Default_Handler

.weak PendSV_Handler
.thumb_set PendSV_Handler,Default_Handler

.weak SysTick_Handler
.thumb_set SysTick_Handler,Default_Handler

