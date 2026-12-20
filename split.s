.intel_syntax noprefix
.global _start

_start:
    mov r10, [rsp+16]
    jmp loop

loop:
    cmp BYTE PTR [r10], 0x0
    je end

    mov rdx, 1
    mov rsi, r10
    mov rdi, 1
    mov rax, 1
    syscall

    mov rdx, 1
    lea rsi, [rip+newline]
    mov rdi, 1
    mov rax, 1
    syscall

    inc r10
    jmp loop

end:
    mov rdi, 0
    mov rax, 60
    syscall

newline:
    .asciz "\n"