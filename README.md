# STM32F103 Bare-Metal Template

A minimal, clean template for STM32F103 bare-metal development using direct register access.

## 📁 Project Structure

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

## 🛠️ Prerequisites

- `arm-none-eabi-gcc` - ARM GCC toolchain
- `openocd` - For flashing (or `st-flash`)
- ST-Link V2 programmer

## 🚀 Usage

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

## 📝 Configuration

- **Device**: STM32F103 (Medium Density)
- **Flash**: 32KB at 0x08000000
- **RAM**: 10KB at 0x20000000
- **Example**: LED blink on PC13

## 🔧 Customization

1. **Change target device**: Edit `CFLAGS` in Makefile (e.g., `-DSTM32F10X_HD` for high density)
2. **Modify memory**: Edit `linker.ld` MEMORY section
3. **Add peripherals**: Use direct register access in `main.c`

## 📖 Example Code

The template includes a simple LED blink example on PC13 using direct register access (no HAL/StdPeriph library overhead).

## 📦 What's Included

- ✅ Complete vector table with all STM32F103 interrupts
- ✅ Proper startup code with .data/.bss initialization
- ✅ Minimal CMSIS headers only
- ✅ Clean Makefile with build/flash/clean targets
- ✅ Optimized linker script
- ✅ No bloated libraries

## 🎯 Features

- **Minimal**: Only essential files (~12 files total)
- **Fast**: Compiles in <1 second
- **Small**: ~728 bytes for basic blink
- **Clean**: Well-organized directory structure
- **Template-ready**: Easy to duplicate and modify

---

**Happy Embedded Programming!** 🚀

