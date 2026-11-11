`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/11/2026 06:03:16 PM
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

    parameter STOP_TIME = 350,
              SHIFT_SIZE = 10;

    reg t_rst, t_clk, t_load, t_dir;
    reg [SHIFT_SIZE - 1:0] t_in;
    reg t_serial_in;

    wire [SHIFT_SIZE - 1:0] t_out;
    wire t_serial_out;

    piso #(.SHIFT_SIZE(SHIFT_SIZE)) DUT (
        .rst(t_rst),
        .clk(t_clk),
        .load(t_load),
        .dir(t_dir),
        .in(t_in),
        .out(t_out),
        .serial_in(t_serial_in),
        .serial_out(t_serial_out)
    );

    always #14 t_clk = ~t_clk; // 35.71 MHz, T = 28 ns

    initial begin
        t_clk = 1;
        t_rst = 1;
        #5 t_rst = 0;
    end

    initial begin
    t_dir = 0;
    t_load = 0;
    t_in = 10'b1100101011;
    t_serial_in = 0;

    #10 t_load = 1;
    #28 t_load = 0;

    #28 t_serial_in = 1;
    #28 t_serial_in = 0;

    #56 t_dir = 1;

    #28 t_serial_in = 1;
    #28 t_serial_in = 0;

    #28 t_load = 1;
    t_in = 10'b0011011101;
    #28 t_load = 0;
end

    initial #STOP_TIME $finish;

endmodule
