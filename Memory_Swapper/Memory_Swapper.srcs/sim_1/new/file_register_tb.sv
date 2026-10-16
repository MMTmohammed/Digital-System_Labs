`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2026 02:57:47 PM
// Design Name: 
// Module Name: file_register_tb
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


module file_register_tb();
    parameter ADDRESS_SIZE = 4, 
              DATA_SIZE = 4,
              STOP_TIME = 26;
    
    bit t_rst, t_w, t_clk;
    reg [ADDRESS_SIZE - 1: 0] t_addrw, t_addrr;
    reg [DATA_SIZE - 1: 0] t_data;
    wire [DATA_SIZE - 1: 0] t_out;
    
    file_register #(
        .ADDRESS_SIZE(ADDRESS_SIZE),
        .DATA_SIZE(DATA_SIZE)) 
        DUT (
            .clk(t_clk),
            .rst(t_rst),
            .w(t_w),
            .data(t_data),
            .addrw(t_addrw),
            .addrr(t_addrr),
            .out(t_out)
        );
    
    
    always #2 t_clk = ~t_clk;
    
    initial begin
        t_rst = 0;
        #2 t_rst = 1;
    end 
    
    initial begin 
        t_w = 1; t_addrr = 'b0;
        t_data = 4'b1000; t_addrw = 4'b0000;
        #4 t_data = 4'b1100; t_addrw = 4'b0001;
        #4 t_data = 4'b1110; t_addrw = 4'b0010;
    end
    
    initial begin 
        #12 t_w = 0; t_addrr = 4'b0000;
        #4 t_addrr = 4'b0001;
        #4 t_addrr = 4'b0010;
    end 
    
    
    initial #STOP_TIME $finish;
endmodule
