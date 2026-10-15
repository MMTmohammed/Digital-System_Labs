`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2026 06:48:22 PM
// Design Name: 
// Module Name: down_counter_tb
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


module down_counter_tb();
    parameter STOP_TIME = 64;
    
    reg t_set2max, t_clk, t_en;
    wire [3: 0] t_cntd;
    
    down_counter c (
        .set2max(t_set2max),
        .clk(t_clk),
        .en(t_en),
        .cntd(t_cntd)
    );
    
    always #2 t_clk = ~t_clk;
    
    initial begin 
        t_set2max = 0; t_clk = 0; t_en = 1;
        #2 t_set2max = 1;
    end 
    
    initial #STOP_TIME $finish;
endmodule
