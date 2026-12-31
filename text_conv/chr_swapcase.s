.intel_syntax noprefix
.global _start

_start:
	MOV RBX, [RSP+16]
	XOR BYTE PTR [RBX], 0X20

	MOV RDX, 1
	MOV RSI, RBX
	MOV RDI, 1
	MOV RAX, 1
	SYSCALL

	MOV RDX, 1
	LEA RSI, [RIP+newline]
	MOV RDI, 1
	MOV RAX, 1
	SYSCALL

	MOV RDI, 0
	MOV RAX, 60
	SYSCALL
newline:
	.asciz "\n"