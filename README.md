UWE Worksheet 1 – An Echo of Assembler

Introduction

This repository contains my solutions for **Worksheet 1: An Echo of Assembler**. The worksheet introduces assembly language programming using NASM on a Linux system.

The programs demonstrate basic arithmetic, input and output, loops, arrays, conditional statements and linking assembly language programs with C.

Repository Structure

```text
worksheet-1-assembler/
├── README.md
├── Makefile
├── screenshots/
│   ├── makefile.png
│   ├── task1.png
│   ├── task1_2.png
│   ├── welcome.png
│   ├── welcome_error.png
│   ├── array.png
│   ├── range.png
│   └── range_error.png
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

Requirements

The programs were developed and compiled in a Linux environment using:

- NASM – Netwide Assembler
- GCC – GNU Compiler Collection
- Make – build automation tool
- 32-bit compilation and linking support

How to Compile

Open a terminal in the repository directory and run:

```bash
make
```

The Makefile compiles and links all five programs.

To remove the generated object files and executables, run:

```bash
make clean
```

Task 1 – Basic Arithmetic

**File:** `src/task1.asm`

This program demonstrates basic arithmetic operations in assembly language.

It:
1. Stores two integer values in the data section.
2. Loads the first value into the EAX register.
3. Adds the second value to EAX.
4. Prints the result using the supplied assembly I/O routines.

**Expected output:**

```text
30
```

**Screenshot:**

![Task 1 output](screenshots/task1.png)

Task 1.2 – Adding User-Entered Numbers

**File:** `src/task1_2.asm`

This program asks the user to enter two integers and calculates their sum.

It:
1. Displays a prompt asking for the first number.
2. Reads the first integer and stores it in memory.
3. Displays a prompt asking for the second number.
4. Reads and stores the second integer.
5. Adds the two values.
6. Displays both numbers and their sum.

**Example input:**

```text
10
20
```

**Expected output:**

```text
The sum of 10 and 20 is: 30
```

**Screenshot:**

![Task 1.2 output](screenshots/task1_2.png)

Task 2 – Welcome Message

**File:** `src/task2_welcome.asm`

This program demonstrates user input, output and looping.

It:
1. Asks the user to enter their name.
2. Asks how many times the welcome message should be displayed.
3. Checks that the number entered is between 51 and 99 inclusive.
4. If the number is valid, displays the welcome message the requested number of times.
5. If the number is outside the permitted range, displays an error message.

The program uses the C library functions `printf` and `scanf` for input and output.

**Example valid input:**

```text
Alex
51
```

**Expected behaviour:**

The program displays `Welcome, Alex!` 51 times.

**Screenshot:**

![Welcome message output](screenshots/welcome.png)

Invalid Input Test

If the user enters a number outside the range 51–99, the program displays an error message.

**Example input:**

```text
Alex
50
```

**Expected output:**

```text
Error: Number must be between 51 and 99.
```

**Screenshot:**

![Welcome error output](screenshots/welcome_error.png)

Task 2 – Array Sum

**File:** `src/task2_array.asm`

This program demonstrates how to initialise and access an array in assembly language.

It:
1. Reserves memory for an array containing 100 integers.
2. Uses a loop to initialise the array with values from 1 to 100.
3. Uses another loop to add all the array elements together.
4. Displays the final sum.

**Expected output:**

```text
The sum of the array is: 5050
```

The result is 5050 because the program adds all integers from 1 to 100.

**Screenshot:**

![Array sum output](screenshots/array.png)

Task 2 – Range Sum

**File:** `src/task2_range.asm`

This program calculates the sum of values within a range selected by the user.

It:
1. Initialises an array containing the integers from 1 to 100.
2. Asks the user for a starting number.
3. Asks the user for an ending number.
4. Checks that both numbers are between 1 and 100.
5. Checks that the starting number is not greater than the ending number.
6. Adds the values in the selected range.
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

**Screenshot:**

![Range sum output](screenshots/range.png)

Invalid Range Test

The program also checks for invalid ranges.

For example, entering 100 as the starting number and 1 as the ending number should display:

```text
Invalid range!
```

**Screenshot:**

![Invalid range output](screenshots/range_error.png)

Build Screenshot

The following screenshot shows the successful compilation of the five programs using the Makefile.

![Successful build](screenshots/makefile.png)

 Testing

The programs should be tested using the following examples:

| Program | Test input | Expected result |
|---|---|---|
| Task 1 | No input | 30 |
| Task 1.2 | 10 and 20 | 30 |
| Welcome | Alex and 51 | Welcome message displayed 51 times |
| Welcome | Alex and 50 | Error message |
| Array Sum | No input | 5050 |
| Range Sum | 1 and 10 | 55 |
| Range Sum | 1 and 100 | 5050 |
| Range Sum | 10 and 20 | 165 |
| Range Sum | 50 and 100 | 3825 |
| Range Sum | 100 and 1 | Invalid range |
| Range Sum | 0 and 10 | Invalid range |
| Range Sum | 1 and 101 | Invalid range |

Conclusion

This worksheet provided practical experience with NASM assembly language programming in a Linux environment.

The exercises covered arithmetic operations, memory storage, user input and output, loops, arrays, conditional branching and linking assembly programs with C.

The Makefile was used to automate the compilation and linking process, making it easier to build all the programs from one command.
https://github.com/Strawberry0099/worksheet-1-assembler
