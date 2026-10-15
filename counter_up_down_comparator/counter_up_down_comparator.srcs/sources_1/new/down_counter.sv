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
        output reg [3: 0] cntd
    );
    always @(posedge clk, negedge set2max) begin 
        if (!set2max) 
            cntd = 4'b0111;
        else if (en) 
            if (cntd > 4'b0000)
                cntd = cntd - 1;
            else 
                cntd = 4'b0111;
        else 
            cntd = cntd;
    end  
endmodule
