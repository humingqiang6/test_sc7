section .text
    global _start

_start:
    mov ecx, 10          ; contador inicializado en 10

bucle:
    ; Aquí va el cuerpo del bucle
    ; Por ejemplo, decrementar el contador
    dec ecx

    ; Comparar el contador con 0
    cmp ecx, 0

    ; Saltar a la etiqueta 'bucle' si no es cero
    jnz bucle

    ; Terminar programa
    mov eax, 1
    int 0x80