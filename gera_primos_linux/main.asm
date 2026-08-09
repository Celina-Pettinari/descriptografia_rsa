; section: .text - codigo, .data - variaveis, .bss - variavel dinamica
; registradores:
;   eax - retorno / auxiliador
;   edx - retorno / auxiliador
;   ecx - controle de loop
; --------------------------------------------------------------------------


BITS 64                         ; define como win-32
global gerar_primos             ; nome de exportacao da funcao

extern alloc                    ; aloca o vetor
extern divide                   ; gera os numeros primos


section .data
    endereco dq 0               ; endereco do vetor usando 8 bytes
    tamanho dq 0                ; tamanho do vetor
    bytes dq 0                  ; quantidade de numeros primos em bytes
    
    nome db "vetor_asm_win.txt", 0



section .text
gerar_primos:
    xor rcx, rcx                ; rcx = 0
    push rbx


loop_alloc:
; chama alloc, verifica se rax == NULL
; se for, incrementa rcx e tenta mais 5 vezes

    inc rcx
    cmp rcx, 6
    jz fim
    
    call alloc
    cmp rax, 0
    jz loop_alloc
    
    mov qword [endereco], rax
    mov qword [tamanho], rdx
    
    mov rax, [rsp+4]            ; segundo parametro do C++
    mov rdx, [rsp+8]            ; primeiro parametro
    
    
main:
; executa o gerador de numeros primos e desloca o rsp da heap

    push qword [endereco]
    push qword [tamanho]
    push qword [endereco]
    
    call divide
    mov qword [bytes], rax

arquivo:
; gera o arquivo, abre no modo escrita e fecha
; parametros sys_open:
;   pede para o sistema abrir / criar o arquivo,
;   nome, abrir no modo escrita / leitura ou criar,
;   habilitar para leitura e escrita
; sys_write:
;   envia o codigo da interrupcao, endereco do arquivo,
;   endereco dos dados, tamanho dos dados
; sys_close:
;   flag da interrupcao e endereco do arquivo
    
    
    mov rax, 2                  ; sys_open
    mov rdi, [nome]             ; Nome do arquivo
    mov rsi, 65                 ; O_WRONLY (1) | O_CREAT (64)
    mov rdx, 0644q              ; (rw-r--r--)
    syscall
    
    mov rdi, [rax]              ; salva o endereco do arquivo
    
    mov rax, 1                  ; sys_write
    mov rsi, [endereco]         ; vetor
    mov rdx, [bytes]            ; Tamanho em bytes
    syscall
    
    mov rax, 3                  ; sys_close
    syscall


fim:
; libera a memoria do heap e faz o retorno para o c++
; parametros _VirtualFree@12:
;   libera a memoria e a torna utilizavel
;   tamanho do heap, endeco do heap
    
    mov rax, 11                 ; Número da syscall sys_munmap (0x5b)
    mov rdi, [endereco]         ; ebx = Endereço inicial da memória alocada
    mov rsi, [tamanho]          ; ecx = Mesmo tamanho usado na alocação
    syscall
    
    pop rbx
    ret