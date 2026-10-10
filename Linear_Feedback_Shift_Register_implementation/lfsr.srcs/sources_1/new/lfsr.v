`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/10/2026 05:28:20 PM
// Design Name: 
// Module Name: lfsr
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


module lfsr #(
    parameter FF = 3
    )(
    input clk, rst,
    input [FF - 1: 0] val,
    output reg [FF - 1: 0] Q
    );
 
    reg eq;
    always @(posedge clk, negedge rst) begin 
        if (~rst)
            Q <= val;
        else 
            eq = Q[1] ^ Q[0]; 
            Q = {eq, Q[FF - 1: 1]};        
    end
endmodule
