
section .data
    name_prompt db "Enter your name: ", 0
    number_prompt db "How many times (51-99)? ", 0
    name_format db "%49s", 0
    number_format db "%d", 0
    welcome_format db "Welcome, %s!", 10, 0
    error_msg db "Error: Number must be between 51 and 99.", 10, 0

section .bss
    username resb 50
    count resd 1
    counter resd 1

section .text
    global asm_main
    extern printf
    extern scanf

asm_main:
    enter 0,0

    ; Ask for the user's name
    push dword name_prompt
    call printf
    add esp, 4

    ; Read the name
    push dword username
    push dword name_format
    call scanf
    add esp, 8

    ; Ask how many messages
    push dword number_prompt
    call printf
    add esp, 4

    ; Read the number
    push dword count
    push dword number_format
    call scanf
    add esp, 8

    ; Check that the number is greater than 50
    mov eax, [count]
    cmp eax, 50
    jle error

    ; Check that the number is less than 100
    cmp eax, 100
    jge error

    ; Start counter at zero
    mov dword [counter], 0

welcome_loop:
    mov eax, [counter]
    cmp eax, [count]
    jge finish

    ; Print welcome message
    push dword username
    push dword welcome_format
    call printf
    add esp, 8

    inc dword [counter]
    jmp welcome_loop

error:
    push dword error_msg
    call printf
    add esp, 4

finish:
    mov eax, 0
    leave
    ret
