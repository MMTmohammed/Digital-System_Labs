`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/08/2026 08:24:00 PM
// Design Name: 
// Module Name: comparator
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


module comparator #(
    parameter RESOLUTION = 8, FINAL_VALUE = 4
    )(
    input Rst, Clk,
    input [RESOLUTION - 1: 0] duty,
    output reg Out
    );
    
    wire Tick;
    timer #(.FINAL_VALUE(FINAL_VALUE)) T(
        .Clk(Clk),
        .Rst(Rst),
        .Out(Tick)
    );
    
    wire [RESOLUTION - 1: 0] R;
    up_counter #(RESOLUTION) UpC (
        .Clk(Clk), 
        .Rst(Rst), 
        .En(Tick),
        .Out(R)
        );
    
    always @(posedge Clk, negedge Rst) begin 
        if (~Rst) 
            Out = 0;
        else if(R < duty) 
            Out = 1;
        else 
            Out = 0;
    end   
endmodule
