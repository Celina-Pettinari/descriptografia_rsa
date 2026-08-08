; modulo de alocacao de memoria
; o objetivo é um loop simples para definir o maximo de memoria
; todo argumento é colocado na pilha na ordem invertida
; a funcao recebe 4 parametros:
;   1- lpAddress: o endereco de alocacao
;   2- dwSize: tamanho desejado
;   3- flAllocationType: o que vai fazer
;   4- flProtect: como é armazenado
; o endereco é retornado em eax, sendo null para falha
; edx - tamanho do endereco, ecx - controle de loop


; ----------------------------------------------------------------------------


BITS 32                     ; define como win-32
global _alloc               ; nome de exportacao do modulo

extern VirtualAlloc         ; chama a funcao VirtualAlloc da lib kernel32.dll

%define MiB_64 67108864     ; troca esse nome pelo valor de 64Mib em byte


section .text
_alloc:
    xor ecx, ecx


start:
; incrementa ecx
; se edx <= 0, ocorreu falha, entao tenta mais tres vezes e finaliza

    inc ecx
    cmp ecx, 4
    jz fim                  ; goto se flag zero == true
    
    mov edx, 314572800       ; inicia em 300 MB


main:
    xor eax, eax
    
    push 0x04               ; PAGE_READWRITE
    push 0x3000             ; MEM_COMMIT | MEM_RESERVE
    push edx
    push 0                  ; null - o windows escolhe
    call VirtualAlloc
    
    cmp eax, 0
    jz loop_alloc
    ret


loop_alloc:
; faz edx - 64 MiB

    sub edx, MiB_64
    jle start
    jmp main


fim:
; limpa eax e edx retornando 0 (null)
    
    xor eax, eax
    xor edx, edx
    ret