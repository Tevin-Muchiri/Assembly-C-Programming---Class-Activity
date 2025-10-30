section .text
global factorial

factorial:
    cmp rdi, 1
    jle .base

    push rdi         ; save n
    dec rdi
    call factorial   ; factorial(n-1)

    pop rcx          ; rcx = original n
    imul rax, rcx    ; rax = rax * n
    ret

.base:
    mov rax, 1
    ret
