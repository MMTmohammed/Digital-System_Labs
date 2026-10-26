`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/26/2026 03:07:56 PM
// Design Name: 
// Module Name: cmparator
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


module cmparator #(
    POINTERS_SIZE = 3
    )(
    input clk, rst,
    input [POINTERS_SIZE - 1: 0] wp, rp,
    input indicator,
    output reg full, empty
    );
    
    always @(posedge clk, negedge rst) begin 
        if (!rst) begin 
            empty <= 0; 
            full <= 0; 
        end 
        
        else if ({1'b0, rp} == {indicator, wp}) 
            empty <= 1;
            
        else if ({1'b0, rp} == {!indicator, wp})
            full <= 1;      
            
        else begin 
            empty <= 0;
            full <= 0;
        end 
    end    
endmodule
