; Comment

%define FILENAME "Grace_kid.s"
%define CODE "%3$c Comment%2$c%2$c%%define FILENAME %4$cGrace_kid.s%4$c%2$c%%define CODE %4$c%1$s%4$c%2$c%%macro EXECUTE 0%2$cglobal main%2$cextern dprintf%2$cextern open%2$cextern close%2$csection .text%2$cmain:%2$cpush rbx%2$clea rdi, [rel filename]%2$cmov esi, 577%2$cmov edx, 420%2$ccall open%2$cmov rbx, rax%2$cmov rdi, rbx%2$clea rsi, [rel code]%2$clea rdx, [rel code]%2$cmov rcx, 10%2$cmov r8, 59%2$cmov r9, 34%2$cxor rax, rax%2$ccall dprintf%2$cmov rdi, rbx%2$ccall close%2$cpop rbx%2$cxor rax, rax%2$cret%2$csection .data%2$cfilename: db FILENAME, 0%2$ccode: db CODE%2$c%%endmacro%2$cEXECUTE%2$c"
%macro EXECUTE 0
global main
extern dprintf
extern open
extern close
section .text
main:
push rbx
lea rdi, [rel filename]
mov esi, 577
mov edx, 420
call open
mov rbx, rax
mov rdi, rbx
lea rsi, [rel code]
lea rdx, [rel code]
mov rcx, 10
mov r8, 59
mov r9, 34
xor rax, rax
call dprintf
mov rdi, rbx
call close
pop rbx
xor rax, rax
ret
section .data
filename: db FILENAME, 0
code: db CODE
%endmacro
EXECUTE
