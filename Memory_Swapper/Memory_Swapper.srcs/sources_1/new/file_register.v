`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2026 01:10:40 PM
// Design Name: 
// Module Name: file_register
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


module file_register #(
    parameter ADDRESS_SIZE = 8, DATA_SIZE = 8
    )(
    input clk,
    input [DATA_SIZE - 1: 0] data,
    input [ADDRESS_SIZE - 1: 0] address_w, address_r,
    output [DATA_SIZE - 1: 0] out
    );
    
    
    reg [ADDRESS_SIZE - 1: 0] addr;
    always @(posedge clk) begin
        addr[address_w] = data;
    end 
    
    assign out = addr[address_r];
endmodule
