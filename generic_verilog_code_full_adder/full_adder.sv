`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/03/2026 01:14:11 PM
// Design Name: 
// Module Name: full_adder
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


module full_adder(
    output sum, cout,
    input a, b, cin
    );
    
    reg M1, M2, w1, w2;
    half_adder H1 (M1, w1, a, b);
    half_adder H2 (sum, w2, M1, cin);
    or G (cout, w1, w2);
    
endmodule
