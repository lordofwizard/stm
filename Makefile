# STM32F103 Bare-Metal Template Makefile

# Toolchain
CC = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy
SIZE = arm-none-eabi-size

# Target
TARGET = firmware

# Directories
SRC_DIR = src
INC_DIR = inc
BIN_DIR = bin

# Compiler flags
CFLAGS  = -mcpu=cortex-m3
CFLAGS += -mthumb
CFLAGS += -Os
CFLAGS += -Wall
CFLAGS += -nostdlib
CFLAGS += -nostartfiles
CFLAGS += -ffreestanding
CFLAGS += -I$(INC_DIR)
CFLAGS += -DSTM32F10X_MD
CFLAGS += -DUSE_STDPERIPH_DRIVER

# Linker flags
LDFLAGS = -T linker.ld

# Source files
SRCS  = $(SRC_DIR)/main.c
SRCS += $(SRC_DIR)/startup_stm32.s
SRCS += $(SRC_DIR)/system_stm32f10x.c

# Build rules
all: $(BIN_DIR)/$(TARGET).bin

$(BIN_DIR)/$(TARGET).elf: $(SRCS) linker.ld | $(BIN_DIR)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(SRCS)
	$(SIZE) $@

$(BIN_DIR)/$(TARGET).bin: $(BIN_DIR)/$(TARGET).elf
	$(OBJCOPY) -O binary $< $@
	@echo "Build complete: $@"

$(BIN_DIR):
	mkdir -p $(BIN_DIR)

flash: $(BIN_DIR)/$(TARGET).bin
	openocd -f interface/stlink.cfg -f target/stm32f1x.cfg \
		-c "program $< 0x08000000 verify reset exit"

clean:
	rm -rf $(BIN_DIR)

.PHONY: all flash clean
