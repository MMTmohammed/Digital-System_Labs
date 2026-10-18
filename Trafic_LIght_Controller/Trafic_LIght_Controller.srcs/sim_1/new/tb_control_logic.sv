`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/17/2026 05:20:24 PM
// Design Name: 
// Module Name: tb_control_logic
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


module tb_control_logic();
    parameter STOP_TIME = 128;
    parameter FINALE_VALUE1 = 8,
              FINALE_VALUE2 = 2, 
              FINALE_VALUE3 = 10; 
              
    bit t_clk, t_rst;
    reg t_sa, t_sb;
    wire [5: 0] t_gyr;
    
    control_logic #(
        .FINALE_VALUE1(FINALE_VALUE1),
        .FINALE_VALUE2(FINALE_VALUE2),
        .FINALE_VALUE3(FINALE_VALUE3)
    ) DUT (
        .clk(t_clk),
        .rst(t_rst),
        .sa(t_sa),
        .sb(t_sb),
        .gyr(t_gyr)
    );
    
    initial t_clk = 1;
    always #1 t_clk = ~t_clk;
    
    initial begin 
        t_sa = 0; t_sb = 0;
        #3 t_rst = 1;
    end 
    
    initial begin
        forever begin 
            @(negedge t_clk) begin 
            t_sa = $urandom_range(0, 1); t_sb = $urandom_range(0, 1);
            end 
        end 
    end 
    
    initial #STOP_TIME $finish;
endmodule
