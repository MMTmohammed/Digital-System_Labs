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
    input clk,
    output reg [COUNT - 1: 0] out = 0 // initialize out to zero
);    
    always @(posedge clk) begin
        if(out == COUNT - 1) out <= 0;
        else out <= out + 1;       
    end
endmodule












