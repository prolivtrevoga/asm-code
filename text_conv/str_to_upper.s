.intel_syntax noprefix
.global _start

_start:
	mov rbx, [rsp+16]
loop:
	cmp byte ptr [rbx], 0x0
	je done
	cmp byte ptr [rbx], 0x20
	je space
	
	and byte ptr [rbx], 0xDF

space:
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

	dec rdi
	mov rax, 60
	syscall
newline:
	.asciz "\n"