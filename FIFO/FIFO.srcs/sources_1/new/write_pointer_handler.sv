`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/03/2026 06:23:00 PM
// Design Name: 
// Module Name: write_pointer_handler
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


module write_pointer_handler#(
    parameter ADDR_SIZE = 3,
              PTR_SIZE = ADDR_SIZE 
    )(
    input clk, rst, w_en,
    input [PTR_SIZE - 1: 0] r_ptr,
    output reg full, 
    output reg [ADDR_SIZE - 1: 0] w_addr,
    output reg [PTR_SIZE - 1: 0] w_ptr
    );
    
    reg iden;
    
    always @(posedge clk, negedge rst) begin 
        if (!rst) begin 
            w_addr <= 'b0;
            w_ptr <= 'b0;
        end 
    
        else if (!full && w_en) begin 
            if (w_ptr < PTR_SIZE - 1) begin 
                w_addr <= w_ptr;
                w_ptr <= w_ptr + 1;
            end 
            
            else begin 
                w_ptr <= 'b0;
                w_addr <= w_ptr;
                iden = 1'b0;
            end    
        end 
        
        else 
            w_ptr <= w_ptr;
            w_addr <= w_addr;
    end 
    
    assign iden = (w_ptr == (PTR_SIZE - 1))? 1'b1 : 1'b0;
    
    always @(posedge clk, negedge rst) begin
        if (!rst) 
            full <= 0;
        else 
            full <= ({!iden,w_ptr} == {1'b0,r_ptr});
    end 
    
endmodule
