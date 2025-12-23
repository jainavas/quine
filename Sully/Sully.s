global main
extern dprintf
extern sprintf
extern system
extern open

section .text
main:
    push rbx
    mov rbx, 5
    
    cmp rbx, 0
    jl end
    
    lea rdi, [rel filename]
    lea rsi, [rel fmt_file]
    mov rdx, rbx
    xor rax, rax
    call sprintf
    
    lea rdi, [rel filename]
    mov esi, 577
    mov edx, 420
    call open
    mov r12, rax

    mov rdi, r12
    lea rsi, [rel q]
    lea rdx, [rel q]
    mov rcx, 10
    mov r8, rbx
    dec r8
    mov r9, 34
    xor rax, rax
    call dprintf
    
    mov rdi, r12
    mov rax, 3
    syscall
    
    cmp rbx, 1
    jl end
    
    lea rdi, [rel cmd]
    lea rsi, [rel fmt_cmd]
    mov rdx, rbx
    xor rax, rax
    call sprintf
    
    lea rdi, [rel cmd]
    call system
    
end:
    pop rbx
    xor rax, rax
    ret

section .data
fmt_file: db "Sully_%d.s", 0
fmt_cmd: db "nasm -f elf64 Sully_%1$d.s -o Sully_%1$d.o && gcc -no-pie Sully_%1$d.o -o Sully_%1$d && ./Sully_%1$d", 0
q: db "global main%2$cextern dprintf%2$cextern sprintf%2$cextern system%2$cextern open%2$c%2$csection .text%2$cmain:%2$c    push rbx%2$c    mov rbx, %3$d%2$c    %2$c    cmp rbx, 0%2$c    jl end%2$c    %2$c    lea rdi, [rel filename]%2$c    lea rsi, [rel fmt_file]%2$c    mov rdx, rbx%2$c    xor rax, rax%2$c    call sprintf%2$c    %2$c    lea rdi, [rel filename]%2$c    mov esi, 577%2$c    mov edx, 420%2$c    call open%2$c    mov r12, rax%2$c    %2$c    mov rdi, r12%2$c    lea rsi, [rel q]%2$c    lea rdx, [rel q]%2$c    mov rcx, 10%2$c    mov r8, rbx%2$c    dec r8%2$c    mov r9, 34%2$c    xor rax, rax%2$c    call dprintf%2$c    %2$c    mov rdi, r12%2$c    mov rax, 3%2$c    syscall%2$c    %2$c    cmp rbx, 1%2$c    jl end%2$c    %2$c    lea rdi, [rel cmd]%2$c    lea rsi, [rel fmt_cmd]%2$c    mov rdx, rbx%2$c    xor rax, rax%2$c    call sprintf%2$c    %2$c    lea rdi, [rel cmd]%2$c    call system%2$c    %2$cend:%2$c    pop rbx%2$c    xor rax, rax%2$c    ret%2$c%2$csection .data%2$cfmt_file: db %4$cSully_%%d.s%4$c, 0%2$cfmt_cmd: db %4$cnasm -f elf64 Sully_%%1$d.s -o Sully_%%1$d.o && gcc -no-pie Sully_%%1$d.o -o Sully_%%1$d && ./Sully_%%1$d%4$c, 0%2$cq: db %4$c%1$s%4$c, 0%2$c%2$csection .bss%2$cfilename: resb 64%2$ccmd: resb 256%2$c", 0

section .bss
filename: resb 64
cmd: resb 2564
