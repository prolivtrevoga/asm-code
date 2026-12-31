.intel_syntax noprefix
.global _start

_start:
	mov rbx, [rsp+16]
loop:						# проходимся по строке и превращая каждый символ в нижний регистр выводим его
	cmp byte ptr [rbx], 0x0
	je done

	or byte ptr [rbx], 0x20
	mov rdx, 1
	mov rsi, rbx
	mov rdi, 1
	mov rax, 1
	syscall

	inc rbx
	jmp loop
done:						#выводим новую строку и выходим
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