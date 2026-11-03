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
    input clk, w_en, r_en, 
    input [ADDR_SIZE - 1: 0] addr_w, addr_r,
    input [DATA_SIZE - 1: 0] data_in,
    output [DATA_SIZE -1: 0] data_out
    );
    
    localparam DEPTH = 1 << ADDR_SIZE;
    
    reg [DATA_SIZE - 1: 0] mem [0: DEPTH - 1];
    
    always @(posedge clk) begin 
        if(w_en)
            mem[addr_w] <= data_in;
    end  
    
    assign data_out = r_en? mem[addr_r] : {DATA_SIZE{1'b0}};
        
             
endmodule
