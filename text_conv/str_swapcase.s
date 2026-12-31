.intel_syntax noprefix
.global _start

_start:
	mov rbx, [rsp+16]
loop:
	cmp byte ptr [rbx], 0x0
	je done

	xor byte ptr [rbx], 0x20

	mov rdx, 1
	mov rsi, rbx
	mov rdi, 1
	mov rax, 1
	syscall
	
	inc rbx
	jmp loop
done:
	lea rsi, [rip+newline]
	syscall

	mov rdi, 0
	mov rax, 60
	syscall
newline:
	.asciz "\n"