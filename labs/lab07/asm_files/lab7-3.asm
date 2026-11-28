%include 'in_out.asm'
section .data
    msg db 'Наименьшее число: ',0
    A dd 17
    B dd 23
    C dd 45

section .bss
    min resd 1

section .text
    global _start
_start:
    mov ecx,[A]
    mov [min],ecx

    cmp ecx,[B]
    jle check_C
    mov ecx,[B]
    mov [min],ecx

check_C:
    mov ecx,[min]
    cmp ecx,[C]
    jle fin
    mov ecx,[C]
    mov [min],ecx

fin:
    mov eax,msg
    call sprint
    mov eax,[min]
    call iprintLF
    call quit
