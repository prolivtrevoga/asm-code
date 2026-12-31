.intel_syntax noprefix
.global _start

_start:
	mov rbx, [rsp+16]
	and byte ptr [rbx], 0xDF

	mov rdx, 1
	mov rsi, rbx
	mov rdi, 1
	mov rax, 1
	syscall

	lea rsi, [rip+newline]
	syscall

	mov rdi, 0
	mov rax, 60
	syscall
newline:
	.asciz "\n"