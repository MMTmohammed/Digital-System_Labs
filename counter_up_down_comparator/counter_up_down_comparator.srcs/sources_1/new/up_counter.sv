`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2026 03:41:35 PM
// Design Name: 
// Module Name: up_counter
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


module up_counter(
        input clk, rst, en,
        output reg [3: 0] cntu 
    );
    
    always @(posedge clk, posedge rst) begin
        if(rst) 
            cntu <= 4'b0000;
         
        else if (en) 
            if (cntu < 4'b1111)
                cntu <= cntu + 1;
            else 
                cntu <= 4'b0000;
        else 
            cntu <= cntu;
    end  
endmodule
