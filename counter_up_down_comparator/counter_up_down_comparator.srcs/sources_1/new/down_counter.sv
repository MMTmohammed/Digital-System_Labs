`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2026 03:42:40 PM
// Design Name: 
// Module Name: down_counter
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


module down_counter(
        input clk, en, set2max,
        output reg [2: 0] cntd = 3'd7
    );
    always @(posedge clk) begin 
        if (set2max) 
            cntd = 3'b111;
        else if (en) 
            if (cntd > 3'b000)
                cntd = cntd - 1;
            else 
                cntd = 3'b111;
        else 
            cntd = cntd;
    end  
endmodule
