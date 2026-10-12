`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/12/2026 01:20:46 PM
// Design Name: 
// Module Name: mealy_011_detector
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module mealy_011_detector(
    input  clk,
    input  rst,
    input  in,
    output reg out 
    );
    
    parameter S0 = 2'b00,
              S1 = 2'b01,
              S2 = 2'b10;
    
    reg [1: 0] current_state, next_state;
    
    // SC: update the current state on the clock edge 
    always @(posedge clk, negedge rst) begin 
        if(!rst) 
            current_state <= S0;
        else 
            current_state <= next_state;
    end 
    
    // CC: determine next state based on input and current state 
    always @(*) begin 
        next_state = current_state;
        case (current_state)
            S0: next_state = in ? S0 : S1;
            S1: next_state = in ? S2 : S1;
            S2: next_state = in ? S0 : S1;
            default: next_state = S0; 
        endcase  
    end 
    
    // CC: determine the output based on the input and current state 
    
    always @(*) begin 
        case (current_state)
            S0: out = 1'b0;
            S1: out = 1'b0;
            S2: out = in? 1'b1 : 1'b0;
            default: out = 1'b0;
        endcase 

    end 
    
endmodule
