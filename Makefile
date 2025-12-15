# ===============================
# Makefile for Arduino Projects
# ===============================

# MCU and board settings
MCU = atmega328p
F_CPU = 16000000UL           # Arduino Uno clock
PORT = /dev/ttyUSB0          # Adjust to your board's port
BAUD = 115200

# Toolchain
CC = avr-gcc
OBJCOPY = avr-objcopy
CFLAGS = -std=c11 -Wall -Os -mmcu=$(MCU) -DF_CPU=$(F_CPU)

# Directories
SRC_DIR = src
INC_DIR = include
BUILD_DIR = build

# Automatically find all .c files in src/
SRC = $(wildcard $(SRC_DIR)/*.c)
OBJ = $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(SRC))
TARGET = $(BUILD_DIR)/firmware.elf

# ===============================
# Default target
# ===============================
all: $(TARGET)

# Build firmware
$(TARGET): $(OBJ) | $(BUILD_DIR)
	$(CC) $(CFLAGS) -I$(INC_DIR) $^ -o $@
	$(OBJCOPY) -O ihex -R .eeprom $@ $(BUILD_DIR)/firmware.hex
	@echo "Build complete: $(BUILD_DIR)/firmware.hex"

# Compile each source file
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -I$(INC_DIR) -c $< -o $@

# Create build directory
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Flash to Arduino using avrdude
flash: $(TARGET)
	avrdude -V -F -c arduino -p $(MCU) -P $(PORT) -b 115200 -U flash:w:$(BUILD_DIR)/firmware.hex:i
	@echo "Flashing complete!"

# Clean build files
clean:
	rm -rf $(BUILD_DIR)

.PHONY: all flash clean

