; x86汇编程序：使用寄存器计算多个数的和
section .data
    msg db 'Calculation completed', 0

section .bss
    output resb 4        ; 为输出结果预留空间

section .text
    global _start

_start:
    ; 初始化寄存器，加载要相加的值
    mov eax, 5           ; 第一个数
    mov ebx, 15          ; 第二个数
    mov ecx, 25          ; 第三个数
    mov edx, 35          ; 第四个数
    
    ; 执行加法运算序列
    add eax, ebx         ; EAX = EAX + EBX = 5 + 15 = 20
    add eax, ecx         ; EAX = EAX + ECX = 20 + 25 = 45
    add eax, edx         ; EAX = EAX + EDX = 45 + 35 = 80
    
    ; 将最终结果存储到预留的内存空间
    mov [output], eax    ; 保存结果到output变量
    
    ; 可以通过系统调用输出结果（这里简化处理）
    ; 退出程序
    mov eax, 1           ; sys_exit
    xor ebx, ebx         ; 设置退出状态为0 (使用异或清零)
    int 0x80             ; 调用内核