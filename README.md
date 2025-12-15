# Setup Instructions for Arduino Scripts Project

This document explains all the prerequisites and steps to get the project working from a clean environment.

---

## 1. System Requirements

- **OS**: Linux (tested), macOS, or Windows with WSL2
- **Build Tools**:
  - `make`
  - `gcc` / `arm-none-eabi-gcc` (for ARM MCUs)
  - `avr-gcc` (for AVR-based boards like Arduino Uno)
- **Utilities**:
  - `avrdude` (for flashing AVR boards)
  - `dfu-util` (for some ARM boards)
  - `cmake` (optional, if your workflow uses it)
  - `tree` (optional, for directory inspection)

Install on Ubuntu/Debian:

```bash
sudo apt update
sudo apt install build-essential gcc-avr avr-libc avrdude dfu-util make cmake tree
```

---

## 2. Project Structure

```
template/
├── compile_commands.json   # Optional: IDE / code completion
├── compile_flags.txt       # Compiler flags for project
├── include/                # Header files
├── Makefile                # Build instructions
└── src/
    └── main.c             # Entry point
```

- **include/** → put all your `.h` files here.
- **src/** → put all `.c` source files here.
- **Makefile** → defines compilation and flashing rules.

---

## 3. Makefile Workflow

Typical commands:

```bash
# Compile the code
make

# Clean build artifacts
make clean

# Flash the board
make flash
```

> Note: Make sure your Makefile’s MCU target matches your board (e.g., `atmega328p` for Arduino Uno).

---

## 4. Editor / IDE Setup

- **Neovim / Vim**
  - Install `coc.nvim` or `clangd` for autocomplete using `compile_commands.json`

- **VSCode**
  - Install `C/C++` extension
  - Configure `c_cpp_properties.json` to point to `include/` and compiler flags

---

## 5. Library Management

- Include any Arduino libraries in `include/` or configure Makefile `LIB_PATH`.
- Use `#include "library.h"` in your `src/main.c`.

---

## 6. Compiler Flags

- Example flags in `compile_flags.txt`:

```
-std=c11
-Wall
-Wextra
-O2
-ffunction-sections
-fdata-sections
-mcpu=atmega328p   # adjust for MCU
```

- Makefile should read these flags:

```makefile
CFLAGS += $(shell cat compile_flags.txt)
```

---

## 7. Serial / Debugging

- Use `minicom` or `screen` to view serial output:

```bash
screen /dev/ttyUSB0 115200
```

- Ensure permissions:

```bash
sudo usermod -aG dialout $USER
```

---

## 8. Optional Tools

- **fzf + nvim integration**
  - Quickly open source files:

```bash
nvim "$(fzf)"
```

- **clangd / ccls**
  - Use `compile_commands.json` for accurate symbol navigation.

---

## 9. Recommended Workflow

1. Edit `src/main.c` or other source files in `src/`.
2. Build with `make`
3. Flash board with `make flash`
4. Monitor serial output:

```bash
screen /dev/ttyUSB0 115200
```

5. Debug → fix → repeat

---

## 10. Notes

- Always verify your MCU type in Makefile before flashing.
- Any `.c` file added to `src/` will be automatically compiled.
- All `.o`, `.elf`, and `.hex` files are stored in the `build/` directory.
- For cross-platform development, consider Docker or PlatformIO for reproducible builds.
- You can customize `PORT` in Makefile to match your board connection.

