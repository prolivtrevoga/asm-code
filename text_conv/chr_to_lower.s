.intel_syntax noprefix
.global _start

_start:
	mov rax, [rsp+16]
	or byte ptr [rax], 0x20

	mov rdx, 1
	mov rsi, rax
	mov rdi, 1
	mov rax, 1
	syscall

	mov rdx, 1
	lea rsi, [rip+newline]
	mov rdi, 1
	mov rax, 1
	syscall

	mov rdi, 0
	mov rax, 60
	syscall

newline:
	.asciz "\n"