`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/11/2026 06:00:23 PM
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


module piso#(
    parameter SHIFT_SIZE = 10
    )(
    input rst, clk, load, dir,
    input serial_in,
    input [SHIFT_SIZE - 1: 0] in,
    
    output reg [SHIFT_SIZE - 1: 0] out,
    output serial_out
    );
    
    localparam SHIFT_SIZE_VECTOR = SHIFT_SIZE - 1;        
    assign serial_out = dir? out[0] : out[SHIFT_SIZE_VECTOR];
    
    always @(posedge clk, posedge rst) begin
        if (rst) 
            out <= 'b0; 
        else if(load)
            out <= in;
        else begin 
            case(dir) // dir? right : left
                0: out <= {out[SHIFT_SIZE_VECTOR - 1: 0], serial_in};
                1: out <= {serial_in, out[SHIFT_SIZE_VECTOR: 1]};
            endcase
        end 
    end 
endmodule
