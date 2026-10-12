`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/06/2026 09:38:29 PM
// Design Name: 
// Module Name: timer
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


module timer
    #(parameter FINAL_VALUE = 255)(
    input clk, rst, en,
    output done 
    );
    
    localparam BITS = $clog2(FINAL_VALUE + 1);
    
    reg [BITS - 1: 0] Q;
    
    always @(posedge clk, negedge rst) begin 
        if (!rst) Q = 'b0;
        else if (en) begin 
            if (done) Q = 'b0;
            else Q = Q + 1;
            end 
        else Q = Q;
    end   
    
    assign done = Q == FINAL_VALUE; 
endmodule
