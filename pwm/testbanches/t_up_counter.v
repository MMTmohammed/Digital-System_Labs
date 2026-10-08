`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/08/2026 06:37:21 PM
// Design Name: 
// Module Name: t_up_counter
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


module t_up_counter();
    reg t_clk;
    wire [9:0] t_out;
    
    up_counter UpC (t_clk, t_out);
    
    parameter STOP_TIME = 100;
    parameter CLOCKED_TIME = 100;
    
    initial #STOP_TIME $finish;
    
    initial begin 
       t_clk = 0;
        repeat(CLOCKED_TIME)
            #2 t_clk = ~t_clk;
    end
    
endmodule
