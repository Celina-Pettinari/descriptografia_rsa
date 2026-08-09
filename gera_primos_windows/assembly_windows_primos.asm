; section: .text - codigo, .data - variaveis, .bss - variavel dinamica
; registradores:
;   eax - retorno / auxiliador
;   edx - retorno / auxiliador
;   ecx - controle de loop
; --------------------------------------------------------------------------


BITS 32                         ; define como win-32
global _gerar_primos            ; nome de exportacao da funcao


extern _CreateFileA@28          ; cria o arquivo txt
extern _WriteFile@20            ; escreve no arquivo em formato binario
extern _CloseHandle@4           ; fecha o arquivo
extern _VirtualFree@12          ; libera o vetor alocado

extern _alloc                   ; aloca o vetor
extern _divide                  ; gera os numeros primos


section .data
    endereco dd 0               ; endereco do vetor usando 4 bytes
    tamanho dd 0                ; tamanho do vetor
    bytes dd 0                  ; quantidade de numeros primos em bytes
    
    nome db "vetor_asm_win.txt", 0h



section .text
_gerar_primos:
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
; parametros _CreateFileA@28:
;   template de arquivo, cria ou reescreve, sobrescreve o que ja tem,
;   sem seguranca, sem compartilhamento, e modo leitura e escrita
; _WriteFile@20:
;   ponteiro de controle, ponteiro de retorno, tamanho da escrita,
;   dados, endereco do arquivo
; _CloseHandle@4 não precisa de parametros


    push 0                      ; hTemplateFile = NULL
    push 0x80                   ; FILE_ATTRIBUTE_NORMAL
    push 2                      ; CREATE_ALWAYS
    push 0                      ; lpSecurityAttributes = NULL
    push 0                      ; dwShareMode = NULL
    push 0xC0000000             ; GENERIC_READ | GENERIC_WRITE
    push nome                   ; lpFileName
    call _CreateFileA@28
    
    cmp eax, -1                 ; se tiver erro retorna -1
    jz arquivo
    
    push 0                      ; lpOverlapped = NULL
    push edx                    ; lpNumberOfBytesWritten
    push dword [bytes]          ; nNumberOfBytesToWrite
    push dword [endereco]       ; lpBuffer
    push eax                    ; hFile
    call _WriteFile@20
    call _CloseHandle@4
    

fim:
; libera a memoria do heap e faz o retorno para o c++
; parametros _VirtualFree@12:
;   libera a memoria e a torna utilizavel
;   tamanho do heap, endeco do heap
    
    push 0x8000                 ; MEM_RELEASE
    push 0                      ; exigencia do MEM_RELEASE
    push dword [endereco]
    call _VirtualFree@12
    
    ret
