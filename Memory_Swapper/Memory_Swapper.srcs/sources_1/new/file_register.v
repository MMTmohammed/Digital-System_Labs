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
    parameter ADDRESS_SIZE = 4, 
              DATA_SIZE = 4
    )(
    input clk, w, rst,
    input [DATA_SIZE - 1: 0] data,
    input [ADDRESS_SIZE - 1: 0] addrw, addrr,
    output reg [DATA_SIZE - 1: 0] out
    );
    
    reg [DATA_SIZE - 1: 0] mem [0: ADDRESS_SIZE - 1];
     
    always @(posedge clk, negedge rst) begin
        if(!rst)
            out = 'b0;
        
        else if (w)
            mem[addrw] = data;
            
        else 
            out = mem[addrr];
    end 
    
    
endmodule
