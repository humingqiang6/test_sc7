// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with red, yellow, and green lights
// The timing can be adjusted by changing the COUNT_MAX parameter

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg red,           // Red light output
    output reg yellow,        // Yellow light output
    output reg green          // Green light output
);

    // Parameters for timing
    parameter COUNT_MAX = 25'd25000000;  // Counter max value for timing (adjust for different periods)
    
    // State definitions
    parameter RED_STATE = 3'b001,
              GREEN_STATE = 3'b010,
              YELLOW_STATE = 3'b100;
    
    // Internal signals
    reg [24:0] counter;       // Counter for timing
    reg [2:0] current_state;  // Current state of FSM
    reg [2:0] next_state;     // Next state of FSM
    
    // Counter to control timing of each light
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            counter <= 25'b0;
        end else if (current_state != next_state) begin  // Reset counter when state changes
            counter <= 25'b0;
        end else begin
            counter <= counter + 1'b1;
        end
    end
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
        end else begin
            current_state <= next_state;
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                if (counter >= COUNT_MAX)  // Red light duration
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
            end
            GREEN_STATE: begin
                if (counter >= COUNT_MAX)  // Green light duration
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            YELLOW_STATE: begin
                if (counter >= (COUNT_MAX/5))  // Yellow light duration (shorter than red/green)
                    next_state = RED_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            default: next_state = RED_STATE;
        endcase
    end
    
    // Output logic - assign light values based on current state
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                red = 1'b1;
                yellow = 1'b0;
                green = 1'b0;
            end
            GREEN_STATE: begin
                red = 1'b0;
                yellow = 1'b0;
                green = 1'b1;
            end
            YELLOW_STATE: begin
                red = 1'b0;
                yellow = 1'b1;
                green = 1'b0;
            end
            default: begin
                red = 1'b1;   // Default to red for safety
                yellow = 1'b0;
                green = 1'b0;
            end
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire red, yellow, green;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .yellow(yellow),
        .green(green)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units per clock cycle
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #20;
        reset = 0;
        
        // Run for some time to observe the traffic light sequence
        #5000;
        
        // Finish simulation
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Reset: %b | Red: %b | Yellow: %b | Green: %b | State: %s", 
                 $time, reset, red, yellow, green,
                 (uut.current_state == uut.RED_STATE) ? "RED" :
                 (uut.current_state == uut.GREEN_STATE) ? "GREEN" : "YELLOW");
    end
    
endmodule