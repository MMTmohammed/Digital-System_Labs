`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/03/2026 05:28:45 PM
// Design Name: 
// Module Name: mux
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


module mux
    #(parameter N = 3)
    (
    input [N - 1: 0] w0, w1,
    input s,
    output reg [N - 1: 0] y
    );
    
    always @(s, w0, w1) begin
        y = s?w0:w1;
    end 
endmodule