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

extern _VirtualAlloc@16         ; chama a funcao VirtualAlloc da lib kernel32.dll

%define KB_400 409600           ; troca esse nome pelo valor de 400KB em byte


section .text
_alloc:
    xor ecx, ecx


start:
; incrementa ecx
; se edx <= 0, ocorreu falha, entao tenta mais tres vezes e finaliza

    inc ecx
    cmp ecx, 4
    jz fim                      ; goto se flag zero == true
    
    mov edx, 524288000          ; inicia em 500 MB em KB


main:
; tenta fazer a alocacao

    xor eax, eax
    
    push 0x04                   ; PAGE_READWRITE
    push 0x3000                 ; MEM_COMMIT | MEM_RESERVE
    push edx
    push 0                      ; null - o windows escolhe
    call _VirtualAlloc@16
    
    cmp eax, 0                  ; aex == 0, falha na alocacao
    jz loop_alloc
    ret


loop_alloc:
; faz edx - 400 KB
; volta para main se edx > 0

    sub edx, KB_400
    jle start
    jmp main


fim:
; limpa eax e edx retornando 0 (null)
    
    xor eax, eax
    xor edx, edx
    ret
