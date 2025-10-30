section .data
    start   equ 15
    end     equ 25

section .text
    global _start

_start:
    mov rcx, start        
    mov rax, 0            

loop_add:
    add rax, rcx          
    inc rcx               
    cmp rcx, end + 1      
    jne loop_add

    ; exit with exit code = sum (220)
    mov rdi, rax          
    mov rax, 60           
    syscall
