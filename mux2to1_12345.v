// Módulo Verilog para un multiplexor 2:1
module mux2to1(
    input wire in0,    // Entrada 0
    input wire in1,    // Entrada 1
    input wire sel,    // Seleccionador
    output wire out    // Salida
);

    // Asignación de salida basada en la selección
    assign out = sel ? in1 : in0;

endmodule