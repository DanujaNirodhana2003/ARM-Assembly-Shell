# ARM Assembly Shell - CO1020

A functional and interactive command-line shell implemented entirely in **ARM Assembly**. This project was developed as part of the **CO1020: Computer Architecture and Organization** course at the **University of Peradeniya**, Faculty of Engineering.

## 🚀 Overview

This custom shell provides a set of essential commands to interact with the system at a low level. It demonstrates core assembly concepts such as system calls (SVC), memory management, string manipulation, and control flow.

## ✨ Features

- **Standard Commands**:
  - `hello`: A classic greeting to verify execution.
  - `time`: Displays the current system time.
  - `clear`: Refreshes the terminal screen using ANSI escape codes.
  - `help`: Interactive command guide.
  - `exit`: Gracefully terminates the shell environment.

- **Interactive Shell Loop**: Handles user input strings, parses commands, and executes corresponding subroutines.

---

## 🎲 Featured: High-Entropy Random Number Generator

The most advanced feature of this shell is its **Pseudo-Random Number Generator (PRNG)**. Unlike simple linear congruential generators, this implementation leverages **System Entropy** for high randomness.

### How it Works:
1. **Dynamic Seeding**: The generator uses `gettimeofday` (System Call 78) to fetch high-resolution time data (seconds and microseconds).
2. **Entropy Extraction**: It extracts the microsecond component, which varies significantly between executions.
3. **Complexity via Delay**: To prevent sequential numbers from being identical, the code implements a `nanosleep` (System Call 162) between digit generations, ensuring a new time-base for every iteration.
4. **Digit-by-Digit Synthesis**: Users can specify the number of digits (`rand {N}`), and the shell carefully synthesizes a multi-digit number using modular arithmetic and scaling.

---

## 🛠️ Getting Started

### Prerequisites
- An ARM-based system or an emulator (like QEMU).
- `as` (GNU Assembler) or `gcc`.
- `ld` (GNU Linker).

### Compilation
To compile the shell, run the following commands in your terminal:

```bash
# Assemble the source file
as -o shell.o shell.s

# Link to create the executable
gcc -o shell shell.o
```

### Running the Shell
```bash
./shell
```

## 🎓 Academic Context
- **Institution**: University of Peradeniya
- **Faculty**: Faculty of Engineering
- **Course**: CO1020 - Computer Architecture and Organization
- **Semester**: Second Semester

---

## 📝 License
This project is for educational purposes. Feel free to explore and learn!
