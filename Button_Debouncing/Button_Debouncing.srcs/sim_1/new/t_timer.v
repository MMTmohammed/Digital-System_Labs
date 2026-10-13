`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/12/2026 08:32:20 PM
// Design Name: 
// Module Name: t_timer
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


module t_timer();
    parameter FINAL_VALUE = 8;
    parameter STOP_TIME = 64;
    
    reg t_clk, t_timer_reset;
    wire t_timer_done;

    timer #(.FINAL_VALUE(FINAL_VALUE)) T (
        .clk(t_clk),
        .timer_reset(t_timer_reset),
        .timer_done(t_timer_done)
    );
    
    initial forever #2 t_clk = ~t_clk;
     
    
    initial begin 
        t_timer_reset = 1; t_clk = 1;
        #2 t_timer_reset = 0;
    end   
    
    initial #STOP_TIME $finish; 
    
endmodule
