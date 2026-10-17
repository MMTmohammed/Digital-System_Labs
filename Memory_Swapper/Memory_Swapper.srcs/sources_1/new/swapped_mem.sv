`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2026 06:39:00 PM
// Design Name: 
// Module Name: swapped_mem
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

`default_nettype none

module swapped_mem #(
    parameter INPUTNBR1 = 4,
              INPUTNBR2 = 2, 
              DEPTH1 = $clog2(INPUTNBR1),
              DEPTH2 = $clog2(INPUTNBR2),
              ADDRESS_SIZE = 4,
              DATA_SIZE = 4,
              SEL_SIZE = 2
    )(
    input wire clk, rst, swap,
    input wire [ADDRESS_SIZE - 1: 0] addra, addrb, addrr, addrw,
    input wire [DATA_SIZE - 1: 0] data_w,
    output wire [DATA_SIZE - 1: 0] data_r,
    output wire we    
    );
       
    
    wire r1, r2;
    wire c1, c2;
    wire [SEL_SIZE - 1: 0] sel; 
    wire w;
    
    reg [ADDRESS_SIZE - 1: 0] mux_4to1_in1 [0: 3] = '{
        addrb, addra, 0, addrw
    };
    
    reg [ADDRESS_SIZE - 1: 0] mux_4to1_in2 [0: 3] = '{
        0, addrb, addra, addrr
    }; 
    
    reg [DATA_SIZE - 1: 0] mux_2to1_in1 [0: 1] = '{data_w, data_r};
    
    reg mux_2to1_in2 [0: 1] = '{we, 1};
    
    control_logic #(.SEL_SIZE(SEL_SIZE)) CL (
        .clk(clk),
        .rst(rst),
        .swap(swap),
        .w(w),
        .sel(sel)
    );
            
    parameterized_mux #( // left 4to1_mux
        .INPUTNBR(INPUTNBR1),
        .DEPTH(DEPTH1)
    ) mux1_4to1 (
        .sel(sel),
        .in(mux_4to1_in1),
        .out(r1)
    );
    
    parameterized_mux #( // right 4to1_mux 
        .INPUTNBR(INPUTNBR1),
        .DEPTH(DEPTH1)
    ) mux2_4to1 (
        .sel(sel),
        .in(mux_4to1_in2),
        .out(r2)
    );
    
    parameterized_mux #( // 2to1_mux write enable 
        .INPUTNBR(INPUTNBR2),
        .DEPTH(DEPTH2)
    ) mux1_2to1 (
        .sel(w),
        .in(mux_2to1_in1),
        .out(c1)
    );
    
    parameterized_mux #( // 2to1_mux data path
        .INPUTNBR(INPUTNBR2),
        .DEPTH(DEPTH2)
    ) mux2_2to1 (
        .sel(w),
        .in(mux_2to1_in2),
        .out(c2)
    );
      
    
    file_register #(
        .ADDRESS_SIZE(ADDRESS_SIZE),
        .DATA_SIZE(DATA_SIZE)
    )
    
    FR (
        .clk(clk),
        .w(we),
        .rst(rst), // second reset
        .data(c2),
        .addrw(r1),
        .addrr(r2),
        .out(data_r)        
    );
    
   
   
   
    
endmodule

`default_nettype wire
