// Тестовая плата для D-триггера
`timescale 1ns/1ps

module d_flipflop_testbench;
    reg clk;
    reg reset;
    reg d;
    wire q, q_bar;

    // Инстанс D-триггера (предполагается, что модуль d_flipflop уже существует)
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Тактовая частота 100 МГц (период 10 нс)
    end

    // Инициализация теста
    initial begin
        // Инициализация сигналов
        reset = 1;
        d = 0;
        
        // Сброс
        #15;
        reset = 0;
        
        // Тестирование различных значений D
        #10;
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        d = 0;
        
        // Повтор сброса
        reset = 1;
        #10;
        reset = 0;
        
        // Дополнительные тесты
        d = 1;
        #20;
        d = 0;
        #20;
        
        // Завершение
        #20;
        $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_Bar: %b", $time, reset, d, q, q_bar);
    end

endmodule

// Пример простого D-триггера для тестирования
module d_flipflop (
    input clk,
    input reset,
    input d,
    output reg q,
    output wire q_bar
);

    assign q_bar = ~q;

    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;
        else
            q <= d;
    end

endmodule