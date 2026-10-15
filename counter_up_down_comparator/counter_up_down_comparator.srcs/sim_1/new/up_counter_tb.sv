`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2026 05:01:23 PM
// Design Name: 
// Module Name: up_counter_tb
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


module up_counter_tb();
   
    parameter STOP_TIME = 64;
    
    reg t_rst, t_clk, t_en;
    wire [3: 0] t_cntu;
    
    up_counter c (
        .rst(t_rst),
        .clk(t_clk),
        .en(t_en),
        .cntu(t_cntu)
    );
    
    always #2 t_clk = ~t_clk;
    
    initial begin 
        t_rst = 1; t_clk = 0; t_en = 1;
        #2 t_rst = 0; 
        #28 t_en = 0;
    end 
    
    initial #STOP_TIME $finish;
endmodule
