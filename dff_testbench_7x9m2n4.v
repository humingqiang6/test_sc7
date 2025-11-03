// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  
  // D Flip-Flop inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Instantiate the D Flip-Flop module
  d_flip_flop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5 time units to get 10ns period
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Release reset and test with D = 0
    reset = 0;
    #10;
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Change D to 1 on rising edge
    d = 1;
    #10;
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Change D to 0 on rising edge
    d = 0;
    #10;
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Change D to 1 again
    d = 1;
    #10;
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Apply reset again
    reset = 1;
    #10;
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Release reset with D = 1
    reset = 0;
    #10;
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Finish simulation
    #20;
    $finish;
  end

  // Monitor all signals
  initial begin
    $monitor("Time: %0t ns, CLK: %b, Reset: %b, D: %b, Q: %b, Q_bar: %b", 
             $time, clk, reset, d, q, q_bar);
  end
  
endmodule

// D Flip-Flop Module (for reference/completeness)
module d_flip_flop(
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_bar
);

  // Q_bar is simply the inverse of Q
  assign q_bar = ~q;

  // Main flip-flop behavior
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;  // Reset Q to 0
    else
      q <= d;  // Store D value on rising edge of clock
  end

endmodule