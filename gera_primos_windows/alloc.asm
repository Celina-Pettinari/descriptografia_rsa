; modulo de alocacao de memoria
; o objetivo é um loop simples para definir o maximo de memoria
; registradores:
;   rax - retorno
;   rdx - tamanho de alocacao da tentativa
;   rcx - controle de loop
; ----------------------------------------------------------------------------


BITS 64                         ; define como win-32
global alloc                    ; nome de exportacao do modulo

%define KB_400 409600           ; troca esse nome pelo valor de 400KB em byte

section .data
    tentativa dd 0
    
    MB_500 db 0

section .text
alloc:
    xor rcx, rcx

start:
; incrementa rcx
; se rdx <= 0, ocorreu falha, entao tenta mais tres vezes e finaliza

    inc rcx
    cmp rcx, 4
    jz fim                      ; goto se flag zero == true
    
    mov dword[MB_500], 524288000


main:
; tenta fazer a alocacao

    xor rax, rax
    
    mov rax, 9                  ; Número da syscall sys_mmap2
    xor rdi, rdi                ; rdi = NULL (O kernel escolhe o endereço)
    mov rsi, [MB_500]           ; rsi = Tamanho em bytes (ex: 1 página de 4KB)
    mov rdx, 0x3                ; edx = Permissões de leitura e escrita
    mov r10, 0x22               ; rdx = Flags de mapeamento
    mov r8, -1                  ; r8 = fd (File descriptor deve ser -1 para anônimo)
    xor r9, r9                  ; r9 = offset (Deve ser 0)
    syscall                     ; Interrupção do kernel do Linux 32-bit

    cmp rax, -1                 ; Verifica se houve erro (MAP_FAILED)
    jz loop_alloc
    
    mov rdx, [MB_500]
    ret


loop_alloc:
; faz MB_500 - 400 KB
; volta para main se MB_500 > 0

    sub dword [MB_500], KB_400
    jle start
    jmp main


fim:
; limpa rax e rdx retornando 0 (null)
    
    xor rax, rax
    xor rdx, rdx
    ret