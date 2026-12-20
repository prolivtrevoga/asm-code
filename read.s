.intel_syntax noprefix
.global _start
_start:
    mov rdi, [rsp+16]
    mov rsi, 0
    mov rax, 2
    syscall                 # opening a file

    mov rdi, rax
    mov rdx, 256
    mov rsi, rsp
    mov rax, 0
    syscall                 # reading a file into memory

    mov rdx, rax
    mov rsi, rsp
    mov rdi, 1
    mov rax, 1
    syscall                 # output file to terminal

    mov rdi, 0
    mov rax, 60
    syscall                 # exit with code 0
