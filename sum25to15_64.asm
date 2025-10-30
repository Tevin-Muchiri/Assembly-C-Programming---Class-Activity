section .data
    start   equ 25
    end     equ 15

section .text
    global _start

_start:
    mov rcx, start
    mov rax, 0

loop_dec:
    add rax, rcx
    dec rcx
    cmp rcx, end - 1
    jne loop_dec

    mov rdi, rax
    mov rax, 60
    syscall
