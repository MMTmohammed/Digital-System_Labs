`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2026 06:32:56 PM
// Design Name: 
// Module Name: parameterized_mux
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


module parameterized_mux #(
    parameter INPUTNBR = 4,
              DEPTH = $clog2(INPUTNBR)
    )(
        input [DEPTH - 1: 0] sel, 
        input [INPUTNBR - 1: 0] in,
        output reg out 
    );
    
    integer j;
    always @(sel) begin 
        for(j = 0; j < DEPTH - 1; j = j + 1) begin 
            if (sel == j)
                out = in[j];
            else 
                out = 0;
        end 
    end 
endmodule
