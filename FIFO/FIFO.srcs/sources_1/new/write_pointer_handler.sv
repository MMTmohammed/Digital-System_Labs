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
    output [ADDR_SIZE - 1: 0] w_addr,
    output reg [PTR_SIZE - 1: 0] w_ptr
    );
    
    assign w_addr = w_ptr[ADDR_SIZE - 1:0];
    
    always @(posedge clk, negedge rst) begin 
        if (!rst)  
            w_ptr <= 'b0;
            
        else if (!full && w_en) begin 
            if (w_ptr < PTR_SIZE)  
                w_ptr <= w_ptr + 1'b1;
                       
            else 
                w_ptr <= w_ptr;    
        end 
        
        else 
            w_ptr <= w_ptr;
    end 
    
    
    
    always @(*) begin
        full = (w_ptr[ADDR_SIZE - 1:0] == r_ptr[ADDR_SIZE - 1:0]) &&
               (w_ptr[PTR_SIZE - 1] != r_ptr[PTR_SIZE - 1]);
    end 
    
endmodule
