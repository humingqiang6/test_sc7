section .data
    ; Mensagem para armazenar na memória
    msg db 'Dados armazenados na memoria!', 10
    msg_len equ $ - msg
    
    ; Buffer para armazenar dados na memória
    buffer db 256 dup(0)
    
    ; Prefixo do nome do arquivo
    filename_prefix db '/workspace/arquivo_', 0

section .bss
    ; Área de memória adicional para armazenamento
    storage_area resb 1024
    ; Buffer para nome do arquivo com parte aleatória
    filename_buffer resb 64

section .text
    global _start

_start:
    ; Copiar mensagem para a área de armazenamento na memória
    mov esi, msg          ; Fonte: mensagem
    mov edi, storage_area ; Destino: área de armazenamento
    mov ecx, msg_len      ; Tamanho da mensagem
    cld                   ; Limpar direção (incrementar)
    rep movsb             ; Copiar mensagem para área de armazenamento
    
    ; Copiar prefixo do nome do arquivo para o buffer
    mov esi, filename_prefix
    mov edi, filename_buffer
    call copy_string      ; Copiar prefixo para o buffer
    
    ; Gerar parte aleatória para o nome do arquivo
    ; Usaremos o tempo ou um valor pseudo-aleatório
    mov eax, 0x123456     ; Valor pseudo-aleatório
    add eax, [storage_area] ; Adiciona um byte do conteúdo armazenado para variação
    mov ebx, eax
    and ebx, 0xFFFF       ; Pegar os 16 bits menos significativos
    call append_hex_to_filename  ; Adicionar valor hexadecimal ao nome do arquivo
    
    ; Adicionar extensão .txt
    mov esi, txt_ext
    call append_string_to_filename
    
    ; Abrir/criar arquivo para escrita
    mov eax, 8            ; sys_creat
    mov ebx, filename_buffer ; Usar nome de arquivo gerado
    mov ecx, 0644o        ; Permissões do arquivo
    int 0x80              ; Chamar sistema
    
    mov ebx, eax          ; Salvar descritor de arquivo
    
    ; Escrever dados do buffer para o arquivo
    mov eax, 4            ; sys_write
    mov ecx, storage_area ; Ponteiro para os dados armazenados na memória
    mov edx, msg_len      ; Tamanho dos dados
    int 0x80              ; Chamar sistema
    
    ; Fechar arquivo
    mov eax, 6            ; sys_close
    int 0x80              ; Chamar sistema
    
    ; Encerrar programa
    mov eax, 1            ; sys_exit
    mov ebx, 0            ; Código de saída
    int 0x80              ; Chamar sistema

; Função para copiar string
copy_string:
    push eax
    push ecx
    push edi
    push esi
    
    ; Calcular comprimento da string
    mov ecx, 0xFFFFFFFF
    xor al, al
    mov edi, esi
    repne scasb
    not ecx
    dec ecx              ; Subtrair 1 para excluir o null terminator
    
    ; Copiar string
    mov edi, filename_buffer
    rep movsb
    
    pop esi
    pop edi
    pop ecx
    pop eax
    ret

; Função para adicionar string ao nome do arquivo
append_string_to_filename:
    push eax
    push ecx
    push edi
    push esi
    
    ; Encontrar o final do nome do arquivo existente
    mov edi, filename_buffer
    mov ecx, 0xFFFFFFFF
    xor al, al
    repne scasb
    dec edi              ; Voltar para o caractere null
    mov eax, esi         ; Fonte da nova string
    
    ; Calcular comprimento da nova string
    mov esi, eax
    mov ecx, 0xFFFFFFFF
    xor al, al
    repne scasb
    not ecx
    dec ecx              ; Subtrair 1 para excluir o null terminator
    
    ; Copiar nova string para o final do nome do arquivo
    rep movsb
    
    pop esi
    pop edi
    pop ecx
    pop eax
    ret

; Função para converter número hexadecimal para string e adicionar ao nome do arquivo
append_hex_to_filename:
    push eax
    push ebx
    push ecx
    push edx
    push edi
    
    ; Encontrar o final do nome do arquivo existente
    mov edi, filename_buffer
    mov ecx, 0xFFFFFFFF
    xor al, al
    repne scasb
    dec edi              ; Voltar para o caractere null
    
    ; Converter número hexadecimal para string
    mov ecx, 4           ; 4 dígitos hexadecimais
    mov eax, ebx         ; Número a converter
    
convert_loop:
    rol eax, 4           ; Rotacionar 4 bits para a esquerda
    mov edx, eax
    and edx, 0x0F        ; Pegar 4 bits menos significativos
    cmp edx, 9
    jg hex_letter
    add dl, '0'          ; Converter para caractere '0'-'9'
    jmp store_char
hex_letter:
    sub edx, 10
    add dl, 'A'          ; Converter para caractere 'A'-'F'
store_char:
    mov [edi], dl        ; Armazenar caractere no buffer
    inc edi
    loop convert_loop
    
    ; Adicionar null terminator
    mov byte [edi], 0
    
    pop edi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret

section .data
    txt_ext db '.txt', 0