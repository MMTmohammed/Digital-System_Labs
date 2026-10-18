`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/17/2026 03:59:33 PM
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


module timer #(
    parameter FINALE_VALUE = 5
    )(
    input clk, rst, en,
    output done
    );
    
    reg [FINALE_VALUE - 1: 0] count;
    always @(posedge clk, negedge rst) begin 
        if(!rst) 
            count = 'b0;
        else if (en)
            if (count == FINALE_VALUE - 1) 
                count = 'b0;
            else 
                count = count + 1; 
        else 
            count = count;
    end 
    
    assign done = (count == FINALE_VALUE - 1);
endmodule
