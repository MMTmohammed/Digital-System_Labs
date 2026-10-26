`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/26/2026 02:57:41 PM
// Design Name: 
// Module Name: element_counter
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


module element_counter #(
    parameter COUNT_SIZE = 3
    )(
    input clk, r_en, w_en, rst,
    output reg [COUNT_SIZE - 1: 0] w_count,
    output reg [COUNT_SIZE - 1: 0] r_count,
    output reg out
    );
    
    always @(posedge clk, negedge rst) begin 
        if (!rst) begin 
            w_count = 'b0;
            r_count = 'b0;
        end 
    
        else if (w_en) begin 
            if (w_count < COUNT_SIZE - 1) begin 
                w_count <= w_count + 1;
                out <= 0; 
            end 
            
            else begin 
                w_count <= 'b0;
                out <= 1;
            end    
        end
        
        else if (r_en) begin 
            if (r_count < COUNT_SIZE - 1)
                r_count <= r_count + 1;
            else  
                r_count <= 'b0;    
        end
        
        else 
            w_count <= w_count;
            r_count <= r_count;
    end 
    
    
endmodule
