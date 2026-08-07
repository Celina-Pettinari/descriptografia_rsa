; section: .text - codigo, .data - variaveis, .bss - variavel dinamica
; --------------------------------------------------------------------------

BITS 32                     ; define como win-32
global _gerar_primos         ; nome de exportacao da funcao


extern CreateFileA
extern WriteFile
extern CloseHandle
extern VirtualFree          ; chama VirtualFree da mesma biblioteca
extern ExitProcess          ; chama a funcao ExitProcess da mesma lib

extern _alloc
extern _divide

%define MiB_64 67108864     ; troca esse nome pelo valor de 64Mib em byte


section .data
endereco dd 0               ; endereco do vetor usando 4 bytes
tamanho dd 0                ; tamanho do vetor
top_heap dd 0               ; ultimo byte armazenado
num_heap dd 0               ; quantidade de numeros primos

nome db "vetor_asm_win.txt", 0h



section .text
_gerar_primos:
    xor ecx, ecx
    push ecx


loop_alloc:
    pop ecx
    inc ecx
    cmp ecx, 6
    jz fim
    
    push ecx
    call _alloc
    test eax
    jz loop_alloc
    
    mov dword [endereco], eax
    mov dword [top_heap], eax
    mov dword [tamanho], edx
    
    pop eax                 ; resgata o segundo parametro do c
    pop edx                 ; resgata o primeiro parametro
    
    
main:
    push dword [endereco]
    push dword [tamanho]
    push dword [top_heap]
    
    call _divide
    jmp arquivo

arquivo:
    push 0                  ; hTemplateFile = NULL
    push 0x80               ; FILE_ATTRIBUTE_NORMAL
    push 2                  ; CREATE_ALWAYS
    push 0                  ; lpSecurityAttributes = NULL
    push 0                  ; dwShareMode = NULL
    push 0xC0000000         ; GENERIC_READ | GENERIC_WRITE
    push dword [nome]       ; lpFileName
    call CreateFileA
    
    test eax
    js arquivo
    
    push 0                  ; lpOverlapped = NULL
    push ecx                ; lpNumberOfBytesWritten
    push adx                ; nNumberOfBytesToWrite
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
    push [endereco]
    call VirtualFree
    
    push 0                  ; return 0
    call ExitProcess        ; syscall finalizar programa