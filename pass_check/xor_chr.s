.intel_syntax noprefix
.global _start

_start:
	mov rbx, [rsp+16]
	mov al, [rbx]
	xor al, 0x67
	cmp al, 0x48
	je success
	jne exit
success:
	mov rdi, 0
	mov rax, 60
	syscall
exit:
	mov rdi, 1
	mov rax, 60
	syscall