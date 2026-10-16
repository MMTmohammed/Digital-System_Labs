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
              DATA_SIZE = 4
    )(
    input wire clk, rst,
    input wire [ADDRESS_SIZE - 1: 0] addra, addrb, addr_w, addrr, addrw,
    input wire [DATA_SIZE - 1: 0] data,
    output wire w, we, out,
    output wire [DEPTH1 - 1: 0] sel
    );
       
    
    wire r1, r2;
    wire cw, cr, cwe;
    
    reg [ADDRESS_SIZE - 1: 0] mux_4to1_in [0: 3] = '{
        addra, addr_w, 0, addrb
    }; 
    
    reg [ADDRESS_SIZE - 1: 0] mux_2to1_in1 [0: 1] = '{
        addrw, r1
    };
    
    reg [ADDRESS_SIZE - 1: 0] mux_2to1_in2 [0: 1] = '{
        addrr, r2
    };
    
    reg [ADDRESS_SIZE - 1: 0] mux_2to1_in3 [0: 1] = '{
        data, out
    };
    
    parameterized_mux #(
        .INPUTNBR(INPUTNBR1),
        .DEPTH(DEPTH1)
    ) mux1_4to1 (
        .sel(sel),
        .in(mux_4to1_in),
        .out(r1)
    );
    
    parameterized_mux #(
        .INPUTNBR(INPUTNBR1),
        .DEPTH(DEPTH1)
    ) mux2_4to1 (
        .sel(sel),
        .in(mux_4to1_in),
        .out(r2)
    );
    
    parameterized_mux #(
        .INPUTNBR(INPUTNBR2),
        .DEPTH(DEPTH2)
    ) mux1_2to1 (
        .sel(w),
        .in(mux_2to1_in1),
        .out(cw)
    );
    
    parameterized_mux #(
        .INPUTNBR(INPUTNBR2),
        .DEPTH(DEPTH2)
    ) mux2_2to1 (
        .sel(w),
        .in(mux_2to1_in2),
        .out(cr)
    );
    
    parameterized_mux #(
        .INPUTNBR(INPUTNBR2),
        .DEPTH(DEPTH2)
    ) mux3_2to1 (
        .sel(w),
        .in(mux_2to1_in3),
        .out(cr)
    );
    
    
    file_register #(
        .ADDRESS_SIZE(ADDRESS_SIZE),
        .DATA_SIZE(DATA_SIZE)
    )
    FR (
        .clk(clk),
        .w(we),
        .rst(rst), // second reset
        .data(data),
        .addrw(cw),
        .addrr(cr),
        .out(out)        
    );
    
   
   
   
    
endmodule

`default_nettype wire
