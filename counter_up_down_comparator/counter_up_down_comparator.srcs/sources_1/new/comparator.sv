`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2026 03:47:13 PM
// Design Name: 
// Module Name: comparator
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


module comparator#(
//    parameter COUNTER_SIZE = 4
    )(
    input T, clk,
    output E
    );
    
    wire en_u = 1;
    wire en_d;
    
    wire [3: 0] cntu;
    wire [3: 0] cntd;
    
    
    wire rst_logic;
    assign rst_logic = T | en_u;
    
    up_counter  UPC (
        .clk(clk),
        .rst(rst_logic),
        .en(en_d),
        .cntu(cntu)
    );
    
    down_counter DOWNC (
        .clk(clk),
        .en(en_u),
        .set2max(T),
        .cntd(cntd)
    );
    
    assign en_u = (cntu >= 4'b1100); 
    assign en_d = (cntd > 4'b0000);
    
    assign E = cntu;
endmodule
