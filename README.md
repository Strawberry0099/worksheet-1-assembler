# UWE Worksheet 1 – An Echo of Assembler

## 1. Introduction

This repository contains my solutions for UWE Worksheet 1: An Echo of Assembler.

The worksheet introduces assembly language programming using NASM in a Linux environment. The exercises demonstrate arithmetic, user input and output, loops, arrays, conditional statements and linking assembly programs with C.

## 2. Repository Structure

```text
worksheet-1-assembler/
├── README.md
├── Makefile
├── screenshots/
│   ├── task1.png
│   ├── task1_2.png
│   ├── welcome.png
│   ├── welcome_error.png
│   ├── array.png
│   ├── range.png
│   ├── range_error.png
│   └── makefile.png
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

## 3. Requirements

The programs were developed using:

- Linux operating system
- NASM assembler
- GCC compiler
- GNU Make
- 32-bit compilation and linking support

## 4. Compilation Instructions

To compile all programs, open a terminal in the repository directory and run:

```bash
make
```

The Makefile automatically assembles and links all five programs.

To remove generated object files and executable programs, run:

```bash
make clean
```

## 5. Task 1 – Basic Arithmetic

**Source file:** `src/task1.asm`

This program demonstrates basic arithmetic operations in assembly language.

The program:
1. Stores two integer values in memory.
2. Loads the first integer into the EAX register.
3. Adds the second integer to the value in EAX.
4. Displays the result using the assembly I/O routines.

**Expected output:**

```text
30
```

**Screenshot – Task 1:**

![Task 1 output](screenshots/task1.png)

## 6. Task 1.2 – Adding Two User-Entered Numbers

**Source file:** `src/task1_2.asm`

This program asks the user to enter two integers and calculates their sum.

The program:
1. Displays a prompt asking for the first integer.
2. Reads and stores the first integer.
3. Displays a prompt asking for the second integer.
4. Reads and stores the second integer.
5. Adds the two numbers.
6. Displays both numbers and their calculated sum.

**Example input:**

```text
10
20
```

**Expected output:**

```text
The sum of 10 and 20 is: 30
```

**Screenshot – Task 1.2:**

![Task 1.2 output](screenshots/task1_2.png)

## 7. Task 2 – Welcome Message

**Source file:** `src/task2_welcome.asm`

This program demonstrates user input, output and loops.

The program:
1. Asks the user to enter their name.
2. Asks how many times the welcome message should be displayed.
3. Checks whether the number is between 51 and 99 inclusive.
4. If the number is valid, displays the welcome message the requested number of times.
5. If the number is invalid, displays an error message.

The program uses the C library functions `printf` and `scanf` for input and output.

**Example valid input:**

```text
Alex
51
```

**Expected behaviour:**

The program displays `Welcome, Alex!` 51 times.

**Screenshot – Welcome Message:**

![Welcome message output](screenshots/welcome.png)

### 7.1 Invalid Input Test

The program also checks that the entered number is within the permitted range.

For example, entering 50 should display an error message.

**Example input:**

```text
Alex
50
```

**Expected output:**

```text
Error: Number must be between 51 and 99.
```

**Screenshot – Invalid Welcome Input:**

![Welcome error output](screenshots/welcome_error.png)

## 8. Task 2 – Array Sum

**Source file:** `src/task2_array.asm`

This program demonstrates how to initialise an array and calculate the sum of its elements.

The program:
1. Reserves memory for an array containing 100 integers.
2. Uses a loop to initialise the array with values from 1 to 100.
3. Uses another loop to add all the array elements.
4. Displays the final sum.

**Expected output:**

```text
The sum of the array is: 5050
```

The result is 5050 because the program adds all integers from 1 to 100.

**Screenshot – Array Sum:**

![Array sum output](screenshots/array.png)

## 9. Task 2 – Range Sum

**Source file:** `src/task2_range.asm`

This program calculates the sum of integers within a range entered by the user.

The program:
1. Initialises an array containing the integers from 1 to 100.
2. Asks the user to enter a starting number.
3. Asks the user to enter an ending number.
4. Checks that both numbers are between 1 and 100.
5. Checks that the starting number is not greater than the ending number.
6. Calculates the sum of the selected range.
7. Displays the result or an error message if the range is invalid.

**Example input:**

```text
Enter starting number (1-100): 1
Enter ending number (1-100): 10
```

**Expected output:**

```text
The sum is: 55
```

**Screenshot – Range Sum:**

![Range sum output](screenshots/range.png)

### 9.1 Invalid Range Test

The program checks that the starting and ending numbers form a valid range.

For example, entering 100 as the starting number and 1 as the ending number should display:

```text
Invalid range!
```

**Screenshot – Invalid Range:**

![Invalid range output](screenshots/range_error.png)

## 10. Successful Compilation

All five programs can be compiled using the Makefile by running:

```bash
make
```

The following screenshot shows the successful compilation of the programs.

**Screenshot – Makefile Build:**

![Successful Makefile build](screenshots/makefile.png)

## 11. Testing

The following test cases can be used to check the program outputs.

| Program | Input | Expected result |
|---|---|---|
| Task 1 | No input | 30 |
| Task 1.2 | 10 and 20 | 30 |
| Welcome | Alex, 51 | Welcome message displayed 51 times |
| Welcome | Alex, 50 | Error message |
| Array Sum | No input | 5050 |
| Range Sum | 1 and 10 | 55 |
| Range Sum | 1 and 100 | 5050 |
| Range Sum | 10 and 20 | 165 |
| Range Sum | 50 and 100 | 3825 |
| Range Sum | 100 and 1 | Invalid range |
| Range Sum | 0 and 10 | Invalid range |
| Range Sum | 1 and 101 | Invalid range |

## 12. Conclusion

This worksheet provided practical experience with NASM assembly language programming in a Linux environment.

The exercises covered arithmetic operations, memory storage, user input and output, loops, arrays, conditional branching and linking assembly programs with C.

The Makefile was used to automate the compilation and linking process, allowing all five programs to be built using a single command.


https://github.com/Strawberry0099/worksheet-1-assembler
