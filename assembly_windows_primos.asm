; section: .text - codigo, .data - variaveis, .bss - variavel dinamica
; --------------------------------------------------------------------------

BITS 32                     ; define como win-32
global _gerar_primos         ; nome de exportacao da funcao


extern CreateFileA
extern WriteFile
extern CloseHandle
extern VirtualFree          ; chama VirtualFree da mesma biblioteca

extern _alloc
extern _divide

%define MiB_64 67108864     ; troca esse nome pelo valor de 64Mib em byte


section .data
endereco dd 0               ; endereco do vetor usando 4 bytes
tamanho dd 0                ; tamanho do vetor
top_heap dd 0               ; ultimo byte armazenado
num_heap dd 0               ; quantidade de numeros primos
retorno dd 0

nome db "vetor_asm_win.txt", 0h



section .text
_gerar_primos:
    pop dword [retorno]
    xor ecx, ecx


loop_alloc:
    inc ecx
    cmp ecx, 6
    jz fim
    
    call _alloc
    mov dword [endereco], eax
    mov dword [tamanho], eax
    
    cmp dword [endereco], 0
    jz loop_alloc
    
    mov eax, [endereco]
    mov dword [top_heap], eax
    
    pop eax                 ; resgata o segundo parametro do c
    pop edx                 ; resgata o primeiro parametro
    
    
main:
    push dword [endereco]
    push tamanho
    push dword [top_heap]
    
    call _divide
    mov dword [top_heap], eax
    jmp arquivo

arquivo:
    push 0                  ; hTemplateFile = NULL
    push 0x80               ; FILE_ATTRIBUTE_NORMAL
    push 2                  ; CREATE_ALWAYS
    push 0                  ; lpSecurityAttributes = NULL
    push 0                  ; dwShareMode = NULL
    push 0xC0000000         ; GENERIC_READ | GENERIC_WRITE
    push nome       ; lpFileName
    call CreateFileA
    
    cmp eax, 0
    je arquivo
    
    push 0                  ; lpOverlapped = NULL
    push ecx                ; lpNumberOfBytesWritten
    push edx                ; nNumberOfBytesToWrite
    push dword [endereco]   ; lpBuffer
    push eax                ; hFile
    call WriteFile
    call CloseHandle
    

fim:
; chama VirtualFreepara liberar o vetor e encerra o programa
; a funcao recebe 3 parametros:
; lpAddress, dwSize e dwFreeType: operacao
    
    push 0x8000             ; MEM_RELEASE
    push 0                  ; exigencia do MEM_RELEASE
    push dword [endereco]
    call VirtualFree
    
    push 0                  ; return 0
    ret