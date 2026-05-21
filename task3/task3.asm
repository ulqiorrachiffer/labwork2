section .data
    newline db 10
    space db ' '
    minus db '-'
    
section .bss
    input_buf resb 256
    output_buf resb 256

section .text
    global _start

_start:
    ; Читаем ввод
    mov rax, 0
    mov rdi, 0
    mov rsi, input_buf
    mov rdx, 256
    syscall
    
    mov rsi, input_buf
    mov rdi, output_buf
    
    ; Парсим N
    call parse_int
    mov r15, rax    ; N
    
    mov r14, 0      ; счетчик
    
main_loop:
    cmp r14, r15
    je done
    
    call parse_int
    inc r14
    
    cmp rax, 10
    jl single_digit_case
    
    ; Считаем четные цифры
    mov r8, rax
    mov r9, 0
    
digit_loop:
    cmp r8, 0
    je digit_done
    
    mov r10, 10
    xor rdx, rdx
    mov rax, r8
    div r10
    
    mov r8, rax
    test rdx, 1
    jnz digit_loop
    inc r9
    jmp digit_loop
    
digit_done:
    add r9, '0'
    mov [rdi], r9b
    inc rdi
    jmp add_space
    
single_digit_case:
    mov byte [rdi], '-'
    inc rdi
    
add_space:
    cmp r14, r15
    je no_space
    mov byte [rdi], ' '
    inc rdi
    
no_space:
    jmp main_loop
    
done:
    mov rdx, rdi
    sub rdx, output_buf
    
    mov rax, 1
    mov rdi, 1
    mov rsi, output_buf
    syscall
    
    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall
    
    mov rax, 60
    xor rdi, rdi
    syscall

parse_int:
    push rbx
    xor rax, rax
    xor rbx, rbx
    
skip_spaces:
    mov bl, [rsi]
    cmp bl, 0
    je parse_done
    cmp bl, ' '
    je next_char
    cmp bl, 10
    je next_char
    jmp parse_start
    
next_char:
    inc rsi
    jmp skip_spaces
    
parse_start:
    mov bl, [rsi]
    cmp bl, 0
    je parse_done
    cmp bl, ' '
    je parse_done
    cmp bl, 10
    je parse_done
    sub bl, '0'
    imul rax, rax, 10
    add rax, rbx
    inc rsi
    jmp parse_start
    
parse_done:
    pop rbx
    ret