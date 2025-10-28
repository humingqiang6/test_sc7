// Testbench for D Flip-Flop
module dff_testbench;
    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;
    
    // Instantiate the D Flip-Flop module
    // Note: Assuming the D flip-flop module is named 'dff'
    // with inputs: clk, reset, d
    // and outputs: q, q_bar
    dff uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );
    
    // Clock generation - 10 time units period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clk every 5 time units (period of 10)
    end
    
    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        reset = 0;
        
        // Test different input values
        #10;
        d = 1;
        
        #20;
        d = 0;
        
        #20;
        d = 1;
        
        #20;
        d = 0;
        
        // Test reset again
        #10;
        reset = 1;
        
        #10;
        reset = 0;
        
        // Continue with more tests
        #10;
        d = 1;
        
        #20;
        d = 0;
        
        #20;
        
        // End simulation
        $display("Simulation finished");
        $finish;
    end
    
    // Monitor signals
    initial begin
        $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
                 $time, clk, reset, d, q, q_bar);
    end
endmodule