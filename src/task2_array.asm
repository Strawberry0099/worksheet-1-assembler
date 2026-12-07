
%include "asm_io.inc"

section .data
    result_msg db "The sum of the array is: ", 0

section .bss
    numbers resd 100
    total resd 1
    counter resd 1

section .text
    global asm_main

asm_main:
    enter 0,0
    push ebx

    ; Initialise the array
    mov dword [counter], 0

initialise_loop:
    mov eax, [counter]
    cmp eax, 100
    jge calculate_sum

    mov ebx, eax
    inc ebx

    mov dword [numbers + eax*4], ebx

    inc dword [counter]
    jmp initialise_loop

    ; Calculate the sum
calculate_sum:
    mov dword [total], 0
    mov dword [counter], 0

sum_loop:
    mov eax, [counter]
    cmp eax, 100
    jge display_result

    mov ebx, [numbers + eax*4]
    add [total], ebx

    inc dword [counter]
    jmp sum_loop

    ; Display result
display_result:
    mov eax, result_msg
    call print_string

    mov eax, [total]
    call print_int
    call print_nl

    mov eax, 0
    pop ebx
    leave
    ret
