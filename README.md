
# Worksheet 1 – An Echo of Assembler

## Introduction

This repository contains my implementation of Worksheet 1.

The aim of this worksheet was to understand basic assembly programming, calling C from assembly, translating loops and conditionals into assembly, and using Makefiles.

The programs were written using NASM and compiled as 32-bit programs.

## Repository Structure

```text
worksheet-1-assembler/
├── README.md
├── Makefile
├── screenshots/
└── src/
    ├── driver.c
    ├── asm_io.inc
    ├── asm_io.asm
    ├── task1.asm
    ├── task1_2.asm
    ├── task2_welcome.asm
    ├── task2_array.asm
    └── task2_range.asm
```

## Task 1 – Basic Assembly Programming

### Adding two integers

The first program stores two integers in memory and adds them together.

The EAX register is used to hold the first integer. The ADD instruction adds the second integer.

Example:

```asm
mov eax, [number1]
add eax, [number2]
call print_int
```

The program successfully calculates 10 + 20.

Expected output: 30.

![Task 1 output screenshot

### Second lecture program

This program reproduces the example from Week 8, slide 22.

[Explain what the program does here.]

![Task 1 second program screenshot

## Task 2 – Loops and Conditionals

### Welcome message

This program asks the user for their name and how many times to print a welcome message.

It checks that the number is greater than 50 and less than 100.

The CMP instruction compares numbers and conditional jumps control the program flow.

The loop repeats until the requested number of messages has been displayed.

![Welcome program screenshot

![Welcome error screenshot

### Array summation

This program creates an array containing numbers 1 to 100.

The first loop initialises the array. The second loop adds all the values together.

The final answer is 5050.

![Array output screenshot

### Range summation

This program asks the user to enter a starting number and an ending number.

It checks that the range is valid before calculating the sum.

For example, adding the numbers from 1 to 10 produces 55.

![Range output screenshot

![Invalid range screensholt

## Task 3 – Makefile

A Makefile was created to automate the compilation of all programs.

The command:

```bash
make
```

builds all executable programs.

The clean command:

```bash
make clean
```

removes generated object files and executables.

screenshots here##

## Conclusion

This worksheet helped me understand how assembly language works alongside C.

I learned how to use registers, memory, arithmetic instructions, loops, conditional jumps and functions.

I also learned how to use Makefiles to automate the compilation and linking process.

https://github.com/Strawberry0099/worksheet-1-assembler
