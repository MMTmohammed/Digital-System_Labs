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
    parameter RESOLUTION = 8
    )(
    input rest, clk,
    input [RESOLUTION - 1: 0] duty,
    output reg out
    );
    
    wire [RESOLUTION - 1: 0] R;
    up_counter #(RESOLUTION) UpC (
        .clk(clk), 
        .rst(rest), 
        .out(R)
        );
    
    always @(negedge rest, R) begin 
        if (~rest) out = 0;
        else if(R < duty) out = 1;
        else out = 0;
    end   
//    assign out = (R < duty);
endmodule
