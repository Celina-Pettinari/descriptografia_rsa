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
num_3 dd 3                  ; num_3 == 3
num_5 dd 5
num_7 dd 7

endereco dd 0               ; endereco do vetor usando 4 bytes
tamanho dd 0                ; tamanho do vetor
top_heap dd 0               ; ultimo byte armazenado
num_heap dd 0               ; quantidade de numeros primos
div_heap dd 0               ; vai se deslocar para dividir com o heap


section .text
_divide:
    pop dword [top_heap]
    pop dword [tamanho_heap]
    pop dword [endereco]
    
    
start_main
    mov dword [div_heap], endereco
    xor ecx, ecx
    jmp pus
    
main:
    add eax, 2
    adc edx, 0              ; soma edx com 0 + o carry
    
    xor ecx, ecx            ; usa ecx para controle de invalido
    
    inc ecx
    div dword [num_3]
    xor edx, 0
    jz po
    
    inc ecx
    
    pop eax
    pop edx
    div dword [num_5]
    xor edx, 0
    jz po
    
    inc ecx
    
    pop eax
    pop edx
    div dword [num_7]
    xor edx, 0
    jz po
    
    xor ecx, ecx
    jmp div_vetor


pus:
; faz 3 backup de eax e edx usando a pilha em loop

    cmp ecx, 3
    jz main
    
    push edx
    push eax
    inc ecx
    jmp pus


po:
; limpa a pilha no reinicio

    pop eax
    pop edx
    dec ecx
    test ecx
    jg po
    jmp start_main


div_vetor:
    pop eax
    pop edx
    
    push edx
    push eax
    push ecx
    
    mov ecx, div_heap
    test [ecx]
    jz vetor
    
    div [ecx]
    pop ecx
    inc ecx
    test edx
    jz po
    
    cmp dword [top_heap], ecx
    jz vetor
    
    mov ecx, div_heap
    add ecx, 8
    jmp div_vetor
    
    
vetor:
    pop eax
    pop edx
    
    push edx
    
    mov [ecx], edx
    mov [ecx + 4], eax
    
    add ecx, 8
    mov dword [top_heap], ecx
    
    inc dword [num_heap]
    
    mov edx, endereco
    add edx, [tamanho_heap]
    cmp edx, ecx
    jz fim
    
    pop edx
    jmp start_main


fim:
    mov eax, [top_heap]
    ret