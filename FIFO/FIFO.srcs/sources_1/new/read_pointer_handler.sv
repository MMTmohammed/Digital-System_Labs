`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/03/2026 07:59:07 PM
// Design Name: 
// Module Name: read_pointer_handler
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


module read_pointer_handler#(
    parameter ADDR_SIZE = 3,
              PTR_SIZE = ADDR_SIZE 
    )(
    input clk, rst, r_en,
    input [PTR_SIZE - 1: 0] w_ptr,
    output reg empty, 
    output reg [ADDR_SIZE - 1: 0] r_addr,
    output reg [PTR_SIZE - 1: 0] r_ptr
    );
    
   
    
    always @(posedge clk, negedge rst) begin 
        if (!rst) begin 
            r_addr <= 'b0;
            r_ptr <= 'b0;
        end 
    
        else if (empty && r_en) begin 
            if (w_ptr < PTR_SIZE - 1) begin 
                r_addr <= r_ptr;
                r_ptr <= r_ptr + 1;
            end 
            
            else begin 
                r_ptr <= 'b0;
                r_addr <= r_ptr;
            end    
        end 
        
        else 
            r_ptr <= r_ptr;
            r_addr <= r_addr;
    end 
    
   
    
    always @(posedge clk, negedge rst) begin
        if (!rst) 
            empty <= 1;
        else 
            empty <= (r_ptr == w_ptr);
    end 
 
endmodule
