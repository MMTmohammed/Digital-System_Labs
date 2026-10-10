`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/08/2026 06:10:31 PM
// Design Name: 
// Module Name: up_counter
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

module up_counter #(
    parameter COUNT = 8
)(
    input Clk, Rst, En,
    output reg [COUNT - 1: 0] Out
);    
    always @(posedge Clk, negedge Rst) begin
        if (~Rst)
         Out <= 0;
        else if (En)
            if(Out < COUNT - 1) 
                Out <= Out + 1'b1;
            else
                Out <= 0;       
        else 
            Out <= Out;
    end
endmodule
