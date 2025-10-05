# STM32F103 Bare-Metal Template

A minimal, clean template for STM32F103 bare-metal development using direct register access.

**Target Board: STM32F103T6C6 (Low-Density Performance Line)**

This template is specifically configured for the STM32F103T6C6 microcontroller and has been tested on this board. Modifications may be required for other STM32 variants.

## Board Specifications

- **MCU**: STM32F103T6C6
- **Core**: ARM Cortex-M3 32-bit RISC @ 72 MHz
- **Flash**: 32 KB
- **SRAM**: 10 KB
- **Package**: LQFP36 (36-pin)
- **Operating Voltage**: 2.0 to 3.6V
- **Temperature Range**: -40 to +85 degrees C

### Key Features
- 1.25 DMIPS/MHz performance at 0 wait state
- 2x 12-bit ADC (1 us conversion, up to 16 channels)
- 6 Timers (2x 16-bit general purpose, 1x PWM motor control, 2x watchdog, 1x SysTick)
- 26 I/O ports (5V-tolerant)
- Communication: 1x I2C, 2x USART, 1x SPI, USB 2.0, CAN 2.0B
- 7-channel DMA controller
- Debug: SWD & JTAG interfaces
- Low power modes: Sleep, Stop, Standby

## Project Structure

```
.
├── src/                    # Source files
│   ├── main.c             # Application code
│   ├── startup_stm32.s    # Startup code & vector table
│   └── system_stm32f10x.c # System initialization
├── inc/                    # Header files
│   ├── stm32f10x.h        # STM32F10x device definitions
│   ├── core_cm3.h         # Cortex-M3 core definitions
│   ├── system_stm32f10x.h # System header
│   └── stm32f10x_conf.h   # Project configuration
├── bin/                    # Build output (generated)
├── linker.ld              # Linker script
└── Makefile               # Build system
```

## Prerequisites

- `arm-none-eabi-gcc` - ARM GCC toolchain
- `openocd` - For flashing (or `st-flash`)
- ST-Link V2 programmer

## Usage

### Build
```bash
make
```

### Flash to STM32
```bash
make flash
```

### Clean
```bash
make clean
```

## Memory Configuration

- **Flash**: 32KB at 0x08000000
- **SRAM**: 10KB at 0x20000000
- **Stack**: Top of SRAM (0x20002800)
- **Device Type**: STM32F10X_MD (Medium Density)

## Customization for Other STM32 Variants

**Note**: This template is configured specifically for STM32F103T6C6. To use with other STM32 variants:

1. **Change device type**: Edit `CFLAGS` in Makefile
   - Low-density (16-32KB): `-DSTM32F10X_LD`
   - Medium-density (64-128KB): `-DSTM32F10X_MD`
   - High-density (256-512KB): `-DSTM32F10X_HD`
2. **Modify memory sizes**: Edit `linker.ld` MEMORY section to match your device
3. **Update startup file**: Use appropriate startup file from CMSIS for your device
4. **Adjust peripherals**: Verify peripheral availability for your specific chip

## Example Code

The template includes a simple LED blink example on PC13 using direct register access (no HAL/StdPeriph library overhead). This example:
- Configures PC13 as push-pull output at 2 MHz
- Toggles the LED state in an infinite loop
- Uses a simple software delay loop

## What's Included

- Complete vector table with all STM32F103 interrupts
- Proper startup code with .data/.bss initialization
- Minimal CMSIS headers only (no bloated HAL/StdPeriph libraries)
- Clean Makefile with build/flash/clean targets
- Optimized linker script for 32KB Flash / 10KB SRAM
- System initialization code (clock configuration, PLL setup)

## Features

- **Minimal**: Only essential files (12 files total)
- **Fast**: Compiles in under 1 second
- **Small**: 728 bytes for basic blink program
- **Clean**: Well-organized directory structure
- **Bare-metal**: Direct register access for maximum efficiency
- **Template-ready**: Easy to duplicate and modify for new projects

## Pin Configuration

The example code uses PC13 for LED output. Common pin assignments on STM32F103T6C6:
- PC13: Often connected to onboard LED
- PA9/PA10: USART1 TX/RX
- PA11/PA12: USB D-/D+
- PB6/PB7: I2C1 SCL/SDA

Refer to your board schematic for exact pin mappings.

---

**Target**: STM32F103T6C6 | **Core**: Cortex-M3 @ 72MHz | **Memory**: 32KB Flash, 10KB SRAM

