`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/03/2026 02:28:05 PM
// Design Name: 
// Module Name: rca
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


module rca
    #(parameter n = 4)
    (
    input [n-1: 0] x, y,
    input c_in, 
    output [n - 1: 0] sum,
    output c_out 
    );
    
    wire [n: 0] c;
    assign c[0] = c_in;
    assign c_out = c[n];
    
    generate
        genvar k;
        for(k = 0; k < n; k = k + 1) begin: stage
            full_adder FA (sum[k], c[k+1], x[k], y[k], c[k]);
        end     
    endgenerate
endmodule