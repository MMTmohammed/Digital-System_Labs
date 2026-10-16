`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2026 08:00:24 PM
// Design Name: 
// Module Name: control_logic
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

`default_nettype none 

module control_logic #(
    parameter SEL_SIZE = 2
    )(
    input wire clk, rst, swap,
    output reg w, 
    output reg [SEL_SIZE - 1: 0] sel
    );
    
    localparam S0 = 2'b00,
               S1 = 2'b01,
               S2 = 2'b10,
               S3 = 2'b11;
    
    reg [1: 0] current_state, next_state;
    
    always @(posedge clk, negedge rst) begin 
        if(!rst) 
            current_state <= S0;
        else 
            current_state <= next_state;
    end 
    
    always @(*) begin 
        next_state = current_state;
        case (current_state) 
            S0: next_state <= swap? S1 : S0;
            S1: next_state <= swap? S2 : S1;
            S2: next_state <= swap? S3 : S2;
            S3: next_state <= swap? S0 : S3;
            default: next_state <= S0;
        endcase
    end 
    
    always @(*) begin 
        case(current_state)
            S0: begin
                sel <= 2'b00; 
                w <= 1'b0; 
            end
            
            S1: begin
                sel <= 2'b01; 
                w <= 1'b1;
            end
            
            S2: begin 
                sel <= 2'b10; 
                w <= 1'b1;
            end 
            
            S3: begin
                sel <= 2'b11; 
                w <= 1'b1;
            end
        endcase
    end     
    
endmodule

`default_nettype wire