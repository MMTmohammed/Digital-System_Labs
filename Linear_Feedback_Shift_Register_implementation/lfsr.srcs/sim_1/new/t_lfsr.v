`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/10/2026 06:26:06 PM
// Design Name: 
// Module Name: t_lfsr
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


module t_lfsr();
    parameter FF = 3;
    parameter STOP_TIME = 100;
    
    reg t_clk, t_rst;
    reg [FF - 1: 0] t_val;
    wire [FF - 1: 0] t_Q;
    
    lfsr #(.FF(FF)) L(
        .val(t_val),
        .clk(t_clk),
        .rst(t_rst),
        .Q(t_Q)
    );
    
    initial begin 
        t_rst = 0; t_val = 3'b001;
        #5 t_rst = 1;
    end 
    
    initial begin 
        t_clk = 1;
        repeat(STOP_TIME)
            #5 t_clk = ~t_clk;
    end 
    
    initial begin
        $display("________Display Values of Q and Val__________");
        $monitor("Q= %b, Val= %b", t_Q, t_val);
    end 
    
    initial #STOP_TIME $finish; 
endmodule
