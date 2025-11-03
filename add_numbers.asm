section .text
    global _start

; Function to add two numbers
; Takes two integer arguments in registers eax and ebx, returns sum in eax
add_numbers:
    add eax, ebx
    ret

; Example program that uses the add_numbers function
_start:
    ; Load two numbers to add
    mov eax, 5      ; First number
    mov ebx, 7      ; Second number
    
    ; Call the add function
    call add_numbers
    
    ; Result is now in eax (should be 12)
    
    ; Exit program
    mov ebx, 0      ; Exit status
    mov eax, 1      ; Exit syscall number
    int 0x80        ; Call kernel