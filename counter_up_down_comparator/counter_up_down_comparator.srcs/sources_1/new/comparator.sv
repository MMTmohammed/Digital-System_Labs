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


module comparator(
    input T, clk,
    output [2: 0] E
    );
    
    wire en_u, en_d, rst;
    wire [3: 0] cntu;
    wire [2: 0] cntd;
    
    assign en_u = (cntu >= 4'd12); 
    assign en_d = (cntd > 3'd0);
    assign rst = T | en_u;
    
    up_counter UPC (
        .clk(clk),
        .rst(rst),
        .en(en_d),
        .cntu(cntu)
    );
    
    down_counter DOWNC (
        .clk(clk),
        .en(en_u),
        .set2max(T),
        .cntd(cntd)
    );
        
    assign E = cntd;
endmodule
