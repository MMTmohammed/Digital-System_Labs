//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (lin64) Build 2552052 Fri May 24 14:47:09 MDT 2019
//Date        : Fri Nov 13 10:09:55 2026
//Host        : mhmt-TM1701 running 64-bit Ubuntu 26.04.1 LTS
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (clk_in1_0,
    dir_0,
    in_0,
    load_0,
    out_0,
    rst_0,
    serial_in_0,
    serial_out_0);
  input clk_in1_0;
  input dir_0;
  input [9:0]in_0;
  input load_0;
  output [9:0]out_0;
  input rst_0;
  input serial_in_0;
  output serial_out_0;

  wire clk_in1_0;
  wire dir_0;
  wire [9:0]in_0;
  wire load_0;
  wire [9:0]out_0;
  wire rst_0;
  wire serial_in_0;
  wire serial_out_0;

  design_1 design_1_i
       (.clk_in1_0(clk_in1_0),
        .dir_0(dir_0),
        .in_0(in_0),
        .load_0(load_0),
        .out_0(out_0),
        .rst_0(rst_0),
        .serial_in_0(serial_in_0),
        .serial_out_0(serial_out_0));
endmodule
