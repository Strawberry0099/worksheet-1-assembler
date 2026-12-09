
CC = gcc
NASM = nasm

CFLAGS = -m32 -c
LDFLAGS = -m32 -no-pie

SRC = src

all: task1 task1_2 task2_welcome task2_array task2_range

# Compile C driver
$(SRC)/driver.o: $(SRC)/driver.c
	$(CC) $(CFLAGS) $< -o $@

# Compile assembly support library
$(SRC)/asm_io.o: $(SRC)/asm_io.asm
	$(NASM) -I $(SRC)/ -f elf $< -o $@

# Task 1
$(SRC)/task1.o: $(SRC)/task1.asm $(SRC)/asm_io.inc
	$(NASM) -I $(SRC)/ -f elf $< -o $@

task1: $(SRC)/driver.o $(SRC)/task1.o $(SRC)/asm_io.o
	$(CC) $(LDFLAGS) $^ -o $@

# Task 1 second program
$(SRC)/task1_2.o: $(SRC)/task1_2.asm $(SRC)/asm_io.inc
	$(NASM) -I $(SRC)/ -f elf $< -o $@

task1_2: $(SRC)/driver.o $(SRC)/task1_2.o $(SRC)/asm_io.o
	$(CC) $(LDFLAGS) $^ -o $@

# Task 2 welcome program
$(SRC)/task2_welcome.o: $(SRC)/task2_welcome.asm
	$(NASM) -I $(SRC)/ -f elf $< -o $@

task2_welcome: $(SRC)/driver.o $(SRC)/task2_welcome.o
	$(CC) $(LDFLAGS) $^ -o $@

# Task 2 array program
$(SRC)/task2_array.o: $(SRC)/task2_array.asm $(SRC)/asm_io.inc
	$(NASM) -I $(SRC)/ -f elf $< -o $@

task2_array: $(SRC)/driver.o $(SRC)/task2_array.o $(SRC)/asm_io.o
	$(CC) $(LDFLAGS) $^ -o $@

# Task 2 range program
$(SRC)/task2_range.o: $(SRC)/task2_range.asm $(SRC)/asm_io.inc
	$(NASM) -I $(SRC)/ -f elf $< -o $@

task2_range: $(SRC)/driver.o $(SRC)/task2_range.o $(SRC)/asm_io.o
	$(CC) $(LDFLAGS) $^ -o $@

# Clean generated files
clean:
	rm -f $(SRC)/*.o task1 task1_2 task2_welcome task2_array task2_range

.PHONY: all clean

