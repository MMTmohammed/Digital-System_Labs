`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2026 11:09:16 AM
// Design Name: 
// Module Name: piso_tb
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


module piso_tb();
    parameter STOP_TIME = 100,
              SHIFT_SIZE = 4; 
              
    reg t_rst, t_clk, t_load, t_dir;
    reg [SHIFT_SIZE - 1: 0] t_in; 
    wire [3: 0] t_out;
    
    piso #(.SHIFT_SIZE(SHIFT_SIZE)) DUT (
        .rst(t_rst),
        .clk(t_clk),
        .load(t_load),
        .dir(t_dir),
        .in(t_in),
        .out(t_out)
    );
    
    always #2 t_clk = ~t_clk;
    
    initial begin 
        t_clk = 1; t_rst = 1; 
        #3 t_rst = 0; 
    end 
    
    initial begin 
        t_dir = 0; t_load = 0; t_in = 4'b0011; 
        #4 t_load = 1;
        #2 t_load = 0;
        #44 t_dir = 1;
    end 
    
    
    initial #STOP_TIME $finish;
endmodule
