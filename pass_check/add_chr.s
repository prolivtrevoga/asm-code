################################################
# checks the password by adding a number
# to it and comparing it with a predefined value
################################################

.intel_syntax noprefix
.global _start

_start:
	mov rax, [rsp+16]

	add byte ptr [rax], 0x13	# input + 0x13 must equal 0x61
	cmp byte ptr [rax], 0x61
	je success
	jne exit

success:						# displays successful login text and exits with exit code 0
	mov rdx, 15
	lea rsi, [rip+msg]
	mov rdi, 1
	mov rax, 1
	syscall

	mov rdi, 0
	mov rax, 60
	syscall

exit:							# displays login error text and exits with exit code 1
	mov rdx, 15
	lea rsi, [rip+err]
	mov rdi, 1
	mov rax, 1
	syscall
	
	mov rdi, 1
	mov rax, 60
	syscall

msg:
	.asciz "access granted\n"
err:
	.asciz "wrong password\n"