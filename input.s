.intel_syntax noprefix

mov rdx, 128		# number of characters
mov rsi, rsp		# to buffer
mov rdi, 0		# from stdin
mov rax, 0		# read
syscall

mov rdx, rax		# number of characters read
mov rsi, rsp		# from buffer
mov rdi, 1		# to stdout
mov rax, 1		# write
syscall

mov rdi, 0
mov rax, 60		# exit
syscall
