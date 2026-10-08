`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/08/2026 08:33:48 PM
// Design Name: 
// Module Name: t_comparator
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


module t_comparator();
    reg t_d; 
    reg t_clk;
    wire t_sig;
    
    comparator C (t_d, t_clk, t_sig);
    
    parameter STOP_TIME = 200;
    parameter COUNT_NUMBER = 200;
    
    initial #STOP_TIME $finish;
    
    initial begin 
        t_clk = 0; t_d = 4;
        repeat (COUNT_NUMBER) 
            #2 t_clk = ~t_clk;
        end
    
    
    
endmodule
