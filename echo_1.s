.intel_syntax noprefix

mov rdx, 1		# one character
mov rsi, [rsp+16]	# first command line argument
mov rdi, 1		# stdout
mov rax, 1		# write
syscall

mov rdi, 0
mov rax, 60		# exit
syscall
