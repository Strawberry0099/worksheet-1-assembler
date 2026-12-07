
%include "asm_io.inc"

section .data
    start_msg db "Enter starting number (1-100): ", 0
    end_msg db "Enter ending number (1-100): ", 0
    result_msg db "The sum is: ", 0
    error_msg db "Invalid range!", 0

section .bss
    numbers resd 100
    start_num resd 1
    end_num resd 1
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
    jge get_range

    mov ebx, eax
    inc ebx

    mov dword [numbers + eax*4], ebx

    inc dword [counter]
    jmp initialise_loop

get_range:
    ; Ask for starting number
    mov eax, start_msg
    call print_string
    call read_int
    mov [start_num], eax

    ; Ask for ending number
    mov eax, end_msg
    call print_string
    call read_int
    mov [end_num], eax

    ; Check starting number
    mov eax, [start_num]
    cmp eax, 1
    jl invalid

    cmp eax, 100
    jg invalid

    ; Check ending number
    mov eax, [end_num]
    cmp eax, 1
    jl invalid

    cmp eax, 100
    jg invalid

    ; Check starting number <= ending number
    mov eax, [start_num]
    cmp eax, [end_num]
    jg invalid

    ; Start summation
    mov dword [total], 0

    mov eax, [start_num]
    dec eax
    mov [counter], eax

sum_loop:
    mov eax, [counter]
    cmp eax, [end_num]
    jge display_result

    mov ebx, [numbers + eax*4]
    add [total], ebx

    inc dword [counter]
    jmp sum_loop

display_result:
    mov eax, result_msg
    call print_string

    mov eax, [total]
    call print_int
    call print_nl

    jmp finish

invalid:
    mov eax, error_msg
    call print_string
    call print_nl

finish:
    mov eax, 0
    pop ebx
    leave
    ret
