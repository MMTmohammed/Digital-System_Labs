`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2026 10:49:02 AM
// Design Name: 
// Module Name: piso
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

// dir? right : left
module piso #(
    parameter SHIFT_SIZE = 10
    )(
    input rst, clk, load, dir,
    input reg [SHIFT_SIZE - 1: 0] in,
    output reg out
    );
    
    reg [SHIFT_SIZE - 1: 0] values;
    always @(rst, load) begin 
        if (rst) 
            values = 10'b0000000000;
            
        else if(load) 
            values = in;
        else 
            values = values;
    end 
    
    always @(posedge clk) begin
        case(dir) 
            0: out = {values[SHIFT_SIZE - 2: 0], values[SHIFT_SIZE - 1]};
            1: out = {values[0], values[SHIFT_SIZE - 1: 1]};
        endcase
    end 
endmodule
