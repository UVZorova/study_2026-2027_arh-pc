%include 'in_out.asm'
section .data
    msg1 db 'Введите x: ',0
    msg2 db 'Введите a: ',0
    msg3 db 'Результат f(x): ',0

section .bss
    x_str resb 10
    a_str resb 10
    x_val resd 1
    a_val resd 1
    result resd 1

section .text
    global _start
_start:
    mov eax,msg1
    call sprint
    mov ecx,x_str
    mov edx,10
    call sread

    mov eax,x_str
    call atoi
    mov [x_val],eax

    mov eax,msg2
    call sprint
    mov ecx,a_str
    mov edx,10
    call sread

    mov eax,a_str
    call atoi
    mov [a_val],eax

    mov ecx,[x_val]
    cmp ecx,[a_val]
    jge second

    mov eax,[a_val]
    add eax,[a_val]
    sub eax,[x_val]
    mov [result],eax
    jmp fin

second:
    mov dword [result],8

fin:
    mov eax,msg3
    call sprint
    mov eax,[result]
    call iprintLF
    call quit
