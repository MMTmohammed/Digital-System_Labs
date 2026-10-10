`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/10/2026 02:40:47 PM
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
    reg t_Clk, t_Rst;
    wire t_Out;
    
    timer #(.FINAL_VALUE(FINAL_VALUE)) T (
        .Clk(t_Clk),
        .Rst(t_Rst),
        .Out(t_Out)
        );
    
    parameter STOP_TIME = 128;
   
    initial begin 
        t_Rst = 0; 
        #4 t_Rst = 1;
    end  
    
    initial begin 
        t_Clk = 0;
        repeat (STOP_TIME)
            #2 t_Clk = ~t_Clk;
    end
    
    initial #STOP_TIME $finish;
endmodule
