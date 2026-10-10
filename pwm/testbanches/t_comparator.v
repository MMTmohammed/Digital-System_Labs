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
    parameter R = 10, Fv = 4;
    reg [R - 1: 0] t_duty = 8'd4 ; 
    reg t_Clk, t_Rst;
    wire t_Out;
    
    comparator #(.RESOLUTION(R), .FINAL_VALUE(Fv)) Compa (
        .Rst(t_Rst),
        .Clk(t_Clk),
        .duty(t_duty),
        .Out(t_Out)
        );
//    localparam root = $clog(Rs);
    parameter STOP_TIME = 500;
    
    initial begin 
        t_Rst = 0; 
        #10 t_Rst = 1;
    end 
    
    initial begin 
        t_Clk = 0;
        repeat (STOP_TIME)
            #2 t_Clk = ~t_Clk;
    end 
        
//    initial begin 
//        #200 t_duty = 8'd5;
//        #300 t_duty = 8'd8;             
//    end
    
    initial #STOP_TIME $finish;
endmodule
