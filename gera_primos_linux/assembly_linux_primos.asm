; section: .text - codigo, .data - variaveis, .bss - variavel dinamica
; registradores:
;   eax - retorno / auxiliador
;   edx - retorno / auxiliador
;   ecx - controle de loop
; --------------------------------------------------------------------------


BITS 32                         ; define como win-32
global _gerar_primos            ; nome de exportacao da funcao

extern _alloc                   ; aloca o vetor
extern _divide                  ; gera os numeros primos


section .data
    ponteiro db 0644h           ; ponteiro para o arquivo txt
    
    endereco dd 0               ; endereco do vetor usando 4 bytes
    tamanho dd 0                ; tamanho do vetor
    bytes dd 0                  ; quantidade de numeros primos em bytes
    
    nome db "vetor_asm_win.txt", 0



section .text
_gerar_primos:
    push ebx
    xor ecx, ecx                ; ecx = 0


loop_alloc:
; chama alloc, verifica se eax == NULL
; se for, incrementa ecx e tenta mais 5 vezes

    inc ecx
    cmp ecx, 6
    jz fim
    
    call _alloc
    cmp eax, 0
    jz loop_alloc
    
    mov dword [endereco], eax
    mov dword [tamanho], edx
    
    mov eax, [esp+4]            ; segundo parametro do C++
    mov edx, [esp+8]            ; primeiro parametro
    
    
main:
; executa o gerador de numeros primos e desloca o esp da heap

    push dword [endereco]
    push dword [tamanho]
    push dword [endereco]
    
    call _divide
    mov dword [bytes], eax
    jmp arquivo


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
    
    
    mov eax, 5                  ; sys_open
    mov ebx, nome               ; Nome do arquivo
    mov ecx, 65                 ; O_WRONLY (1) | O_CREAT (64)
    mov edx, 0644h              ; (rw-r--r--)
    int 0x80
    
    mov dword[ponteiro], eax    ; salva o endereco do arquivo
    
    mov eax, 4                  ; sys_write
    mov ebx, [ponteiro]         ; Descritor do arquivo
    mov ecx, [endereco]         ; vetor
    mov edx, [bytes]            ; Tamanho em bytes
    int 0x80
    
    mov eax, 6                  ; sys_close
    mov ebx, [endereco]
    int 0x80


fim:
; libera a memoria do heap e faz o retorno para o c++
; parametros _VirtualFree@12:
;   libera a memoria e a torna utilizavel
;   tamanho do heap, endeco do heap
    
    mov eax, 91                 ; Número da syscall sys_munmap (0x5b)
    mov ebx, [endereco]         ; ebx = Endereço inicial da memória alocada
    mov ecx, [tamanho]          ; ecx = Mesmo tamanho usado na alocação
    int 0x80
    
    pop ebx
    ret