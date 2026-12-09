// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.1 (lin64) Build 2552052 Fri May 24 14:47:09 MDT 2019
// Date        : Fri Nov 13 09:57:04 2026
// Host        : mhmt-TM1701 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode synth_stub
//               /home/mhmt/Documents/Projects/Digital-System_Labs/10bit_Bidirectional_PISO_Shift_Register/10bit_Bidirectional_PISO_Shift_Register.srcs/sources_1/bd/design_1/ip/design_1_piso_0_0/design_1_piso_0_0_stub.v
// Design      : design_1_piso_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "piso,Vivado 2019.1" *)
module design_1_piso_0_0(rst, clk, load, dir, serial_in, in, out, serial_out)
/* synthesis syn_black_box black_box_pad_pin="rst,clk,load,dir,serial_in,in[9:0],out[9:0],serial_out" */;
  input rst;
  input clk;
  input load;
  input dir;
  input serial_in;
  input [9:0]in;
  output [9:0]out;
  output serial_out;
endmodule
