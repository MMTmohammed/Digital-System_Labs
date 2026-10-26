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
    input clk, en, rst,
    output out
    );
    
    reg [COUNT_SIZE - 1: 0] count; 
    
    always @(negedge rst) begin 
        if (!rst) 
            count = 'b0;
    end 
    
    always @(posedge clk) begin 
        if (en) begin 
            if (count < COUNT_SIZE - 1)
                count <= count + 1;
            else 
                count <= 'b0;
        end
        
        else 
            count <= count;
    end 
    
    assign out = (count == (COUNT_SIZE - 1))? 1 : 0;
endmodule
