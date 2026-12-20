.intel_syntax noprefix
.global _start
_start:
    mov rdx, 13
    lea rsi, [rip+str]
    mov rdi, 1
    mov rax, 1
    syscall                 # writing a string to the terminal

    mov rdi, 0
    mov rax, 60
    syscall                 # exit with code 0
str:
    .asciz "hello world!\n"