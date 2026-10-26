`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/26/2026 04:14:07 PM
// Design Name: 
// Module Name: memory_register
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


module memory_register #(
    parameter ADDR_SIZE = 3,
              DATA_SIZE = 3
    )(
    input clk, rst, w_en, r_en, 
    input [ADDR_SIZE - 1: 0] addr_w, addr_r,
    input [DATA_SIZE - 1: 0] data_in,
    output reg [DATA_SIZE -1: 0] data_out
    );
    
    reg [DATA_SIZE - 1: 0] mem [ADDR_SIZE - 1: 0];
    
    always @(posedge clk, negedge rst) begin 
        if (!rst) data_out <= 'b0;
         
        else if(w_en)
            mem[addr_w] <= data_in;
            
        else if(r_en)
            data_out <= mem[addr_r];
        
        else 
            data_out <= 'b0;
    end     
endmodule
