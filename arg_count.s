.intel_syntax noprefix
.global _start
_start:
mov rdi, [rsp] # rsp contains the number of arguments
mov rax, 60
syscall
