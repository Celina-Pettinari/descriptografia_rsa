; modulo de alocacao de memoria
; o objetivo é um loop simples para definir o maximo de memoria
; todo argumento é colocado na pilha na ordem invertida
; a funcao recebe 4 parametros:
;   1- lpAddress: o endereco de alocacao
;   2- dwSize: tamanho desejado
;   3- flAllocationType: o que vai fazer
;   4- flProtect: como é armazenado
; registradores:
;   eax - retorno
;   edx - tamanho de alocacao da tentativa
;   ecx - controle de loop


; ----------------------------------------------------------------------------


BITS 32                         ; define como win-32
global _alloc                   ; nome de exportacao do modulo

%define KB_400 409600           ; troca esse nome pelo valor de 400KB em byte

section .data
    tentativa dd 0
    my_ecx db 0
    
    MB_500 db 0

section .text
_alloc:


start:
; incrementa my_ecx
; se edx <= 0, ocorreu falha, entao tenta mais tres vezes e finaliza

    inc dword [my_ecx]
    cmp dword [my_ecx], 4
    jz fim                      ; goto se flag zero == true
    
    mov dword[MB_500], 524288000


main:
; tenta fazer a alocacao

    xor eax, eax
    
    mov eax, 192                ; Número da syscall sys_mmap2 (0xc0)
    xor ebx, ebx                ; ebx = NULL (O kernel escolhe o endereço)
    mov ecx, [MB_500]           ; ecx = Tamanho em bytes (ex: 1 página de 4KB)
    mov edx, 0x3                ; edx = Permissões de leitura e escrita
    mov esi, 0x22               ; esi = Flags de mapeamento
    mov edi, -1                 ; edi = fd (File descriptor deve ser -1 para anônimo)
    xor ebp, ebp                ; ebp = offset (Deve ser 0)
    int 0x80                    ; Interrupção do kernel do Linux 32-bit

    cmp eax, -1                 ; Verifica se houve erro (MAP_FAILED)
    jz loop_alloc
    ret


loop_alloc:
; faz MB_500 - 400 KB
; volta para main se MB_500 > 0

    sub dword [MB_500], KB_400
    jle start
    jmp main


fim:
; limpa eax e edx retornando 0 (null)
    
    xor eax, eax
    xor edx, edx
    ret