# ARM Assembly Shell - CO1020

A functional and interactive command-line shell implemented entirely in **ARM Assembly**. This project was developed as part of the **CO1020: Computer Architecture and Organization** course at the **University of Peradeniya**, Faculty of Engineering.

## 🚀 Overview

This custom shell provides a set of essential commands to interact with the system at a low level. It demonstrates core assembly concepts such as system calls (SVC), memory management, string manipulation, and complex control flow.

## ✨ Core Features

The shell supports a variety of commands, each demonstrating different low-level programming techniques:

- **`hello`**: A simple command that prints a greeting. It demonstrates direct memory addressing and the standard output system call.
- **`time`**: Retrieves and displays the current system time by interfacing with the OS `time()` and `ctime()` functions.
- **`clear`**: Refreshes the terminal screen using ANSI escape sequences (`\033[2J\033[H`), showcasing direct control over terminal behavior.
- **`help`**: Displays a detailed list of available commands in a formatted table.
- **`exit`**: Gracefully terminates the shell process using the `exit` system call (SVC 1).

---

## 🎲 Featured: Smart Random Number Generator

The most technically complex feature of this shell is the **Pseudo-Random Number Generator (PRNG)**. It goes beyond simple math to provide "smarter" randomness:

- **Entropy-Driven Seeding**: Rather than using a static seed, it calls `gettimeofday` (SVC 78) to fetch high-resolution microseconds, ensuring a different starting point every time.
- **Execution Jitter**: It uses `nanosleep` (SVC 162) to introduce a tiny delay between digit calculations. This ensures that even rapid-fire command execution doesn't result in the same time-based numbers.
- **Custom Scalability**: Supports user-defined length with the `rand {N}` command, synthesizing multi-digit numbers through custom division and modulo subroutines.

---

## ⚙️ Compilation & Usage

This project is written for ARM architecture. If you are on an x86/Windows system, you can use the ARM cross-compiler and QEMU emulator.

### Prerequisites (Ubuntu/WSL)
```bash
sudo apt update
sudo apt install -y gcc-arm-linux-gnueabihf qemu-user
```

### Compilation
To compile the shell, run the following commands:

```bash
# Assemble the source file
arm-linux-gnueabihf-as -o shell.o shell.s

# Link to create the executable (using -static for the emulator)
arm-linux-gnueabihf-gcc -static -o shell shell.o
```

### Running the Shell
```bash
# Run using the QEMU emulator
qemu-arm ./shell
```

## 🎓 Academic Context
- **Institution**: University of Peradeniya
- **Faculty**: Faculty of Engineering
- **Course**: CO1020 - Computer Architecture and Organization
- **Semester**: Second Semester

---

## 📝 License
This project is for educational purposes. Feel free to explore and learn!
