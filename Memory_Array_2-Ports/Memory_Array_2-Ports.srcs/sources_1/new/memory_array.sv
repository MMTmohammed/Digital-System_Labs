`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/25/2026 09:56:45 PM
// Design Name: 
// Module Name: memory_array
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


module memory_array #(
    parameter ADDR_WIDTH = 4,
              DATA_WIDTH = 4
    )(
        input clk, we, 
        input [ADDR_WIDTH - 1: 0] r_addr, w_addr, 
        input [DATA_WIDTH - 1: 0] w_data, 
        output [DATA_WIDTH - 1: 0] r_data
    );
    
    reg [DATA_WIDTH - 1: 0] mem [0: 2 ** ADDR_WIDTH - 1];
    
    // write data 
    always @(posedge clk) begin 
        if (we) begin 
            mem[w_addr] <= w_data;
        end 
    end 
    
    // read data 
    assign r_data = mem[r_addr];

    
    
endmodule













