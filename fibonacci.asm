section .text
    global _start

_start:
    mov eax, 0          ; first Fibonacci number
    mov ebx, 1          ; second Fibonacci number
    mov ecx, 8          ; remaining numbers
    mov edi, 1          ; running sum

fib_loop:
    mov edx, eax
    add edx, ebx
    mov eax, ebx
    mov ebx, edx
    add edi, ebx
    loop fib_loop

    mov eax, 60
    xor edi, edi
    syscall