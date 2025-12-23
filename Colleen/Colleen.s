; holo
global main
extern printf
section .text
print:push rbx
mov rdi, code
mov rsi, code
mov rdx, 10
mov rcx, 34
call printf
pop rbx
ret
main:push rbx ;holo2
call print
pop rbx
ret
section .data
code: db "; holo%2$cglobal main%2$cextern printf%2$csection .text%2$cprint:push rbx%2$cmov rdi, code%2$cmov rsi, code%2$cmov rdx, 10%2$cmov rcx, 34%2$ccall printf%2$cpop rbx%2$cret%2$cmain:push rbx ;holo2%2$ccall print%2$cpop rbx%2$cret%2$csection .data%2$ccode: db %3$c%1$s%3$c%2$c"
