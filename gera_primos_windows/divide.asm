; realiza o encontro dos numeros primos a partir de 1 sem contar o 2;
; realiza uma divizao por 3, 5 e por 7
; se em qulquer uma der resto 0, retorna para main e incrementa
; depois é feito o mesmo teste com cada numero do vetor
; por ultimo o canditado é armazenado
; registradores:
;   rax - 32 bits baixos do numero primo (os ultimos 32)
;   rdx - os 32 bits superiores
;   ecx - bytes de pulo atual
; estado dos registradores pós divisão:
;   rax - resultado
;   rdx - resto

; ------------------------------------------------------------------------


BITS 32                         ; define como win-32
global _divide                  ; nome de exportacao do modulo


section .bss
    byte_8 resb 8               ; edx com eax


section .data
    num_eax dd 1                ; backup do eax
    num_edx dd 1                ; backup do edx
    num_ecx dd 0                ; ultimo byte armazenado

    num_3 dd 3                  ; num_3 == 3
    num_5 dd 5
    num_7 dd 7
    
    endereco dd 0               ; endereco do vetor usando 4 bytes
    tamanho dd 0                ; tamanho do vetor em bytes
    quantidade dd 0             ; quantidade de numeros primos


section .text
_divide:
; pega os paramatros da funcão

    mov eax, [esp + 4]
    mov edx, [esp + 8]
    mov ecx, [esp + 16]
    
    mov dword [tamanho], edx
    mov dword [endereco], ecx
    
    mov dword [byte_8], ecx
    add ecx, 4
    mov dword [byte_8 + 4], ecx
    
    
main:
; faz backup, incrementa e atualiza o backup
; divide, testa o resto e faz backup
; se passou zera ecx

    mov eax, [num_eax]
    mov edx, [num_edx]
    
    add eax, 2
    adc edx, 0
    mov dword [num_eax], eax
    mov dword [num_edx], edx
    
    mov dword [num_eax], eax
    mov dword [num_edx], edx
    
    div dword [num_3]
    cmp edx, 0
    jz main
    
    mov eax, [num_eax]
    mov edx, [num_edx]
    
    div dword [num_5]
    cmp edx, 0
    jz main
    
    mov eax, [num_eax]
    mov edx, [num_edx]
    
    div dword [num_7]
    cmp edx, 0
    jz main
    
    xor ecx, ecx


div_vetor:
; faz backup, divide e verifica se o tamanho de bytes == tamanho
; se não, faz backup do ecx, avanca no heap e salva em um "unico registrador"
    
    mov eax, [num_eax]
    mov edx, [num_edx]
    
    div dword [byte_8]
    cmp edx, 0
    jz main
    
    cmp dword [tamanho], ecx
    jz vetor
    
    mov dword [num_ecx], ecx
    mov ecx, [endereco]
    
    add ecx, [num_ecx]
    mov dword [byte_8], ecx
    add ecx, 4
    
    mov dword [byte_8 + 4], ecx
    
    mov ecx, [num_ecx]
    add ecx, 4
    jmp div_vetor
    
    
vetor:
; backup, move edx e eax, para os proximos 16 bytes do endereco
; verifica se tamanho == ecx

    mov eax, [num_eax]
    mov edx, [num_edx]
    
    mov dword [endereco + ecx], edx
    add ecx, 4
    mov dword [endereco + ecx], eax
    
    inc dword [quantidade]
    
    add edx, [tamanho]
    sub edx, 16
    sub edx, ecx
    cmp edx, 0
    jle fim
    
    jmp main


fim:
    mov eax, [endereco + ecx]
    mov edx, ecx
    ret