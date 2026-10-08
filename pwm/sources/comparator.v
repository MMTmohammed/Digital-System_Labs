`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/08/2026 08:24:00 PM
// Design Name: 
// Module Name: comparator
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


module comparator (
    input [9: 0] d,
    input clk,
    output reg sig
    );
    
    wire [9: 0] R;
    up_counter UpC (clk, R);
    
    always @(R) begin 
        if (R < d) sig = 1;
        else sig = 0;
    end 
    
    
endmodule
