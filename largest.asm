section .data
numbers dd 34, 7, 23, 32, 5, 62, 18, 42
count equ 8

section .text
global _start

_start:
    mov esi, numbers
    mov eax, [esi]
    add esi, 4
    mov ecx, count-1

find_loop:
    cmp eax, [esi]
    jge next
    mov eax, [esi]

next:
    add esi, 4
    loop find_loop

    mov edi, eax

    mov eax, 60
    xor edi, edi
    syscall