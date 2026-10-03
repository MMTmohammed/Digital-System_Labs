`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/03/2026 05:35:03 PM
// Design Name: 
// Module Name: multi_mux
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


module multi_mux(
    input [2: 0] a1, b1,
    input [4: 0] a2, b2,
    input s1, s2,

    output sum
    );
    
    wire [2: 0] y1;
    wire [2: 0] y1;
    
    mux M1 (a1, b1, s1, y1);
    mux M2 (a2, b2, s2, y2);
    
    or G (sum, y1, y2);
endmodule
