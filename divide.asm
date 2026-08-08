; rax - 32 bits baixos do numero primo (os ultimos 32)
; rdx - os 32 bits superiores
; ecx - controla a limpeza e armazenamento do loop
; eax += 2, para evitar pares a partir do valor inicial
; se resto (edx) == 0, nao é primo, limpa a pilha e reinicia
; se passar no teste, comeca a dividir pela pilha

; ------------------------------------------------------------------------


BITS 32                     ; define como win-32
global _divide               ; nome de exportacao do modulo

section .data
num_eax dd 0
num_edx dd 0

num_3 dd 3                  ; num_3 == 3
num_5 dd 5
num_7 dd 7

retorno dd 0

endereco dd 0               ; endereco do vetor usando 4 bytes
tamanho dd 0                ; tamanho do vetor
top_heap dd 0               ; ultimo byte armazenado
num_heap dd 0               ; quantidade de numeros primos
div_heap dd 0               ; vai se deslocar para dividir com o heap


section .text
_divide:
    pop dword [retorno]
    pop dword [top_heap]
    pop dword [tamanho]
    pop dword [endereco]
    
    
start_main
    mov ecx, [endereco]
    mov dword [div_heap], ecx
    
main:
    add eax, 2
    adc edx, 0              ; soma edx com 0 + o carry
    
    mov dword [num_eax], eax
    mov dword [num_edx], edx
    
    div dword [num_3]
    xor edx, 0
    jz main
    
    mov eax, [num_eax]
    mov edx, [num_edx]
    
    div dword [num_5]
    xor edx, 0
    jz main
    
    mov eax, [num_eax]
    mov edx, [num_edx]
    
    div dword [num_7]
    xor edx, 0
    jz main
    
    jmp div_vetor


div_vetor:
    mov eax, [num_eax]
    mov edx, [num_edx]
    
    cmp dword [ecx], 0
    jz vetor
    
    div dword [ecx]
    xor edx, 0
    jz main
    
    cmp dword [top_heap], ecx
    jz vetor
    
    add ecx, 8
    jmp div_vetor
    
    
vetor:
    mov eax, [num_eax]
    mov edx, [num_edx]
    
    mov [ecx], edx
    mov [ecx + 4], eax
    
    add ecx, 8
    mov dword [top_heap], ecx
    
    inc dword [num_heap]
    
    mov edx, [endereco]
    add edx, [tamanho]
    sub edx, 16
    sub edx, ecx
    cmp edx, 0
    jle fim
    
    jmp start_main


fim:
    mov eax, [top_heap]
    push dword [retorno]
    ret