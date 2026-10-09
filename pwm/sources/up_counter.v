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
    input clk, rst,
    output reg [COUNT - 1: 0] out
);    
    always @(posedge clk, negedge rst) begin
        if (!rst)
            out <= 0;
        else if(out < COUNT - 1) 
            out <= out + 1'b1;
        else
            out <= 0;       
    end
endmodule












