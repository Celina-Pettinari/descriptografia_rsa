;   para desempenho no lugar de mov e cmp, sera usado xor e or
; section: .text - codigo, .data - variaveis, .bss - variavel dinamica

BITS 32     ; define como win-32

global start       ; nome de exportacao da funcao

extern VirtualAlloc     ; chama a funcao VirtualAlloc da lib kernel-32
extern VirtualFree      ; chama VirtualFree da mesma biblioteca


%define MiB_64 67108864     ; troca esse nome pelo valor de 64Mib em byte


section .data
endereco db 0       ; endereco do vetor
tamanho db 0        ; tamanho do vetor
incr db 0       ; controle do loop -- talvez trocar por ecx


section .text
;parte 1 - alocacao de memoria
;o objetivo é um loop simples para definir o maximo de memoria
;todo argumento é colocado na pilha na ordem invertida
;a funcao recebe 4 parametros:
;   1- lpAddress: o endereco de alocacao
;   2- dwSize: tamanho desejado
;   3- flAllocationType: o que vai fazer
;   4- flProtect: como é armazenado
;   o endereco é retornado em eax, sendo null para falha
;edx vai ser o valor do tamanho, ebx o endereco

start
; explicado em loop_alloc

    xor eax, eax
    or eax, incr
    xor eax, 3
    jz fim
    
    xor edx, edx
    or edx, 314572800       ; inicia em 300 MB


alloc:
    xor ebx, ebx
    xor eax, eax
    
    push 0x04       ; PAGE_EXECUTE_READWRITE
    push 0x3000     ; MEM_COMMIT | MEM_RESERVE
    push edx
    push 0      ; null - o windows escolhe
    
    call VirtualAlloc
    or ebx, eax
    xor ebx, 0
    jz loop_alloc
    
    or [endereco], eax
    or [tamanho], edx
    jmp main


loop_alloc:
;   incrementa incr, verifica se edx == 0, continua o loop
;   se == 0, tenta mais duas vezes e finaliza

    inc eax
    add [incr], eax
    dec eax
    
    sub edx, MiB_64
    jz start
    jmp alloc