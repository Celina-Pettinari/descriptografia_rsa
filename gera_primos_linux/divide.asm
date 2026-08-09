; realiza o encontro dos numeros primos a partir de 1 sem contar o 2;
; realiza uma divizao por 3, 5 e por 7
; se em qulquer uma der resto 0, retorna para main e incrementa
; depois é feito o mesmo teste com cada numero do vetor
; por ultimo o canditado é armazenado
; registradores:
;   rax - 64 bits baixos do numero primo (os ultimos 64)
;   rdx - os 64 bits superiores
;   rcx - bytes de pulo atual
; estado dos registradores pós divisão:
;   rax - resultado
;   rdx - resto

; ------------------------------------------------------------------------


BITS 64                         ; define como win-64
global divide                   ; nome de exportacao do modulo


section .bss
    byte_16 resb 16             ; rdx com rax


section .data
    num_rax dq 1                ; backup do rax
    num_rdx dq 1                ; backup do rdx
    num_rcx dq 0                ; ultimo byte armazenado

    num_3 dq 3                  ; num_3 == 3
    num_5 dq 5
    num_7 dq 7
    
    endereco dq 0               ; endereco do vetor usando 8 bytes
    tamanho dq 0                ; tamanho do vetor em bytes
    quantidade dq 0             ; quantidade de numeros primos


section .text
divide:
; pega os paramatros da funcão

    mov rax, [rsp + 4]
    mov rdx, [rsp + 8]
    mov rcx, [rsp + 16]
    
    mov qword [tamanho], rdx
    mov qword [endereco], rcx
    
    mov qword [byte_16], rcx
    add rcx, 4
    mov qword [byte_16 + 4], rcx
    
    
main:
; faz backup, incrementa e atualiza o backup
; divide, testa o resto e faz backup
; se passou zera rcx

    mov rax, [num_rax]
    mov rdx, [num_rdx]
    
    add rax, 2
    adc rdx, 0
    mov qword [num_rax], rax
    mov qword [num_rdx], rdx
    
    mov qword [num_rax], rax
    mov qword [num_rdx], rdx
    
    div qword [num_3]
    cmp rdx, 0
    jz main
    
    mov rax, [num_rax]
    mov rdx, [num_rdx]
    
    div qword [num_5]
    cmp rdx, 0
    jz main
    
    mov rax, [num_rax]
    mov rdx, [num_rdx]
    
    div qword [num_7]
    cmp rdx, 0
    jz main
    
    xor rcx, rcx


div_vetor:
; faz backup, divide e verifica se o tamanho de bytes == tamanho
; se não, faz backup do rcx, avanca no heap e salva em um "unico registrador"
    
    mov rax, [num_rax]
    mov rdx, [num_rdx]
    
    div qword [byte_16]
    cmp rdx, 0
    jz main
    
    cmp qword [tamanho], rcx
    jz vetor
    
    mov qword [num_rcx], rcx
    mov rcx, [endereco]
    
    add rcx, [num_rcx]
    mov qword [byte_16], rcx
    add rcx, 4
    
    mov qword [byte_16 + 4], rcx
    
    mov rcx, [num_rcx]
    add rcx, 4
    jmp div_vetor
    
    
vetor:
; backup, move rdx e rax, para os proximos 16 bytes do endereco
; verifica se tamanho == rcx

    mov rax, [num_rax]
    mov rdx, [num_rdx]
    
    mov qword [endereco + rcx], rdx
    add rcx, 4
    mov qword [endereco + rcx], rax
    
    inc qword [quantidade]
    
    add rdx, [tamanho]
    sub rdx, 16
    sub rdx, rcx
    cmp rdx, 0
    jle fim
    
    jmp main


fim:
    mov rax, [endereco + rcx]
    mov rdx, rcx
    ret