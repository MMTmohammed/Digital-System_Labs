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
    parameter DATA_SIZE = 3,
              ADDR_SIZE = 3
    )(
    input clk, rst, w_en, r_en,
    input [DATA_SIZE - 1: 0] data_in,
    output full, empty,
    output [DATA_SIZE - 1: 0] data_out    
    );
    
    // Modified: extra pointer bit
    localparam PTR_SIZE = ADDR_SIZE + 1; 
    
    // Modified: wire instead of reg
    wire [PTR_SIZE - 1: 0] w_ptr, r_ptr;
    wire _w_en, _r_en;
    wire [ADDR_SIZE - 1: 0] w_addr, r_addr;
    wire _full, _empty;
    
    write_pointer_handler #(
        .ADDR_SIZE(ADDR_SIZE),
        .PTR_SIZE(PTR_SIZE)
    ) WH (
        .clk(clk),
        .rst(rst),
        .w_en(w_en),
        .r_ptr(r_ptr),
        .full(_full),
        .w_addr(w_addr),
        .w_ptr(w_ptr)
    );
    
    assign full = _full;
    
    read_pointer_handler #(
        .ADDR_SIZE(ADDR_SIZE),
        .PTR_SIZE(PTR_SIZE)
    ) RH (
        .clk(clk),
        .rst(rst),
        .r_en(r_en),
        .w_ptr(w_ptr),
        .empty(_empty),
        .r_addr(r_addr),
        .r_ptr(r_ptr)
    );
    
    assign empty = _empty;
    
    assign _w_en = w_en && !full;

    // Modified: read only when FIFO is NOT empty
    assign _r_en = r_en && !empty;
    
    memory_register #(
        .ADDR_SIZE(ADDR_SIZE),
        .DATA_SIZE(DATA_SIZE)
    ) MR(
        .clk(clk),
        .w_en(_w_en),
        .r_en(_r_en),
        .addr_w(w_addr),
        .addr_r(r_addr),
        .data_in(data_in),
        .data_out(data_out)
    );

endmodule
