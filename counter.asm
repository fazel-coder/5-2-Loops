section .text
    global _start

_start:
    mov ebx, 0          ; initialize counter

loop_start:
    inc ebx             ; increase counter
    cmp ebx, 10         ; compare with 10
    jl loop_start       ; if less than 10, keep looping

    mov eax, 60         ; system call: exit
    xor edi, edi        ; exit status = 0
    syscall
