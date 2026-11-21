
;--------------------------------
; Программа вычисления функции
; Вариант 1: y = (10 + 2*x)/3
;--------------------------------

%include 'in_out.asm'

SECTION .data
msg: DB 'Введите x: ',0
res: DB 'Результат: ',0

SECTION .bss
x: RESB 80

SECTION .text
GLOBAL _start
_start:

mov eax,msg
call sprint

mov ecx,x
mov edx,80
call sread

mov eax,x
call atoi

mov ebx,2
mul ebx
add eax,10

xor edx,edx
mov ebx,3
div ebx

mov edi,eax

mov eax,res
call sprint

mov eax,edi
call iprintLF

call quit
