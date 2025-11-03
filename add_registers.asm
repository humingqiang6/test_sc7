; x86汇编程序：使用寄存器计算和
section .data
    result db 0          ; 存储结果

section .text
    global _start

_start:
    ; 将数值加载到寄存器中
    mov eax, 10          ; 将10放入EAX寄存器
    mov ebx, 20          ; 将20放入EBX寄存器
    mov ecx, 30          ; 将30放入ECX寄存器
    
    ; 使用寄存器进行加法运算
    add eax, ebx         ; EAX = EAX + EBX (10 + 20 = 30)
    add eax, ecx         ; EAX = EAX + ECX (30 + 30 = 60)
    
    ; 将结果保存到内存
    mov [result], al     ; 将结果的低8位保存到result变量
    
    ; 系统调用退出程序
    mov eax, 1           ; sys_exit系统调用号
    mov ebx, 0           ; 退出状态
    int 0x80             ; 调用内核