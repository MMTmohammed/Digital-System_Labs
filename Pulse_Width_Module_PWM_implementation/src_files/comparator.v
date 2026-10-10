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
    input [RESOLUTION: 0] duty,
    output Out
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
    
    reg D;
    always @(posedge Clk, negedge Rst) begin 
        if (~Rst) 
            D = 0;
        else if(R < duty) 
            D = 1;
        else 
            D = 0;
    end   
    
    assign Out = D;
endmodule
