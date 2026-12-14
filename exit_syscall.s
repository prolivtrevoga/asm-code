.intel_syntax noprefix
.global _start
_start:
mov rdi, 21 # argument
mov rax, 60 # exit system call
syscall
