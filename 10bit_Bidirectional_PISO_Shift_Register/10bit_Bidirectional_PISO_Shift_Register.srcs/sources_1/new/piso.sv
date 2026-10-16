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

module piso #(
    parameter SHIFT_SIZE = 4
    )(
    input rst, clk, load, dir,
    input [3: 0] in,
    output reg [3: 0] out
    );
    
    localparam SHIFT_SIZE_VECTOR = SHIFT_SIZE - 1;        
    always @(posedge clk, negedge rst, load) begin
        if (rst) 
            out <= '0; 
        else if(load)
            out <= in;
        else begin 
            case(dir) // dir? right : left
                0: out <= {out[SHIFT_SIZE_VECTOR - 1: 0], out[SHIFT_SIZE_VECTOR]};
                1: out <= {out[0], out[SHIFT_SIZE_VECTOR: 1]};
            endcase
        end 
    end 
endmodule
