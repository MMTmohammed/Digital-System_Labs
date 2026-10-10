`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/10/2026 11:09:13 AM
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
    parameter FINAL_VALUE = 4
    )(
    input Clk, Rst, 
    output reg Out 
    );
    
  
    reg [FINAL_VALUE - 1: 0] Tick;
    always @(posedge Clk, negedge Rst) begin 
        if (~Rst) begin 
            Tick <= 0; 
            Out <= 0;
        end
        else if (Tick < FINAL_VALUE - 1) begin
            Tick <= Tick + 1'b1;
            Out <= 0;        
        end
        else begin 
            Out <= 1'b1;
            Tick <= 0;
        end 
    end 
//    assign Out = (Tick == (FINAL_VALUE -1));
endmodule
