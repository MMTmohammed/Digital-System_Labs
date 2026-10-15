`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2026 04:12:04 PM
// Design Name: 
// Module Name: comparator_tb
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


module comparator_tb();
//    parameter COUNTER_SIZE = 4;
    parameter STOP_TIME = 64;
    reg t_T, t_clk;
    wire t_E;
    
    comparator Compa (
        .T(t_T),
        .clk(t_clk),
        .E(t_E)
    );
    
    always #2 t_clk = ~t_clk;
    
    initial begin 
        t_T = 1; t_clk = 0;
        #2 t_T = 0;
        #2 t_T = 1;
    end 
    
    initial #STOP_TIME $finish;
endmodule
