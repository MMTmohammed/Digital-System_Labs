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
    parameter t_COUNT = 8;
    reg t_Clk, t_Rst, t_En;
    wire [t_COUNT - 1:0] t_Out;
    
    up_counter #(.COUNT(t_COUNT)) UpC (
        .Clk(t_Clk),
        .Rst(t_Rst),
        .En(t_En),
        .Out(t_Out)
        );
    
    parameter STOP_TIME = 128;
   
    initial begin 
        t_Rst = 0; 
        #2 t_Rst = 1;
    end     
    
    initial begin 
        t_En = 1;
        repeat(STOP_TIME)
            #8 t_En = ~t_En;
    end
    
    initial begin 
        t_Clk = 1;
        repeat (STOP_TIME)
            #2 t_Clk = ~t_Clk;
    end
    
    initial #STOP_TIME $finish;
endmodule
