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
    parameter R = 10;
    reg [R - 1: 0] t_duty = 8'd2 ; 
    reg t_clk, t_rst;
    wire t_out;
    
    comparator #(.RESOLUTION(R)) Compa (
        .rest(t_rst),
        .clk(t_clk),
        .duty(t_duty),
        .out(t_out)
        );
//    localparam root = $clog(Rs);
    parameter STOP_TIME = 500;
    
    initial begin 
        t_rst = 0; t_clk = 0;
        #10 t_rst = 1;
    end 
    
    always #5 t_clk = ~t_clk;
       
        
    initial begin 
        
        #200 t_duty = 8'd5;
        #300 t_duty = 8'd8;
                    
    end
    
    initial #STOP_TIME $finish;
endmodule
