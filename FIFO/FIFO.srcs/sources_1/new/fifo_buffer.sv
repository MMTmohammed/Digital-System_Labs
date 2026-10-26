`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/25/2026 10:32:04 PM
// Design Name: 
// Module Name: fifo_buffer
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


module fifo_buffer #(
    parameter FIFO_DEPTH = 3,
              FIFO_WIDTH = 3
    )(
    input clk, rst, w_en, r_en,
    input [FIFO_WIDTH - 1: 0] data_in,
    output [FIFO_WIDTH - 1: 0] data_out,
    output empty, full
    );
    
    reg [FIFO_DEPTH - 1: 0] wp, rp;
    bit count_en;
    wire indicator;
    
    memory_register #(
        .ADDR_SIZE(FIFO_DEPTH - 1),
        .DATA_SIZE(FIFO_WIDTH)
    ) MR (
        .clk(clk),
        .rst(rst),
        .w_en(w_en),
        .r_en(r_en),
        .addr_r(rp),
        .addr_w(wp),
        .data_in(data_in),
        .data_out(data_out)
    );
    
    comparator #(.POINTERS_SIZE(FIFO_DEPTH)) C (
        .clk(clk),
        .rst(rst),
        .wp(wp),
        .rp(rp),
        .indicator(indicator),
        .full(full),
        .empty(empty)
    );     
    
    
    element_counter #(.COUNT_SIZE(FIFO_DEPTH)) EC (
        .clk(clk),
        .w_en(),
        .r_en(),
        .w_count(wp),
        .r_count(rp),
        .rst(rst),
        .out(indicator)
    );
    
    always @(posedge clk) begin 
        if(we) 
    end 
endmodule
