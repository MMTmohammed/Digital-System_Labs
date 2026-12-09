//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.1 (lin64) Build 2552052 Fri May 24 14:47:09 MDT 2019
//Date        : Fri Nov 13 10:09:55 2026
//Host        : mhmt-TM1701 running 64-bit Ubuntu 26.04.1 LTS
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=2,numReposBlks=2,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (clk_in1_0,
    dir_0,
    in_0,
    load_0,
    out_0,
    rst_0,
    serial_in_0,
    serial_out_0);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_IN1_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_IN1_0, CLK_DOMAIN design_1_clk_in1_0, FREQ_HZ 100000000, INSERT_VIP 0, PHASE 0.000" *) input clk_in1_0;
  input dir_0;
  input [9:0]in_0;
  input load_0;
  output [9:0]out_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input rst_0;
  input serial_in_0;
  output serial_out_0;

  wire clk_in1_0_1;
  wire clk_wiz_0_clk_out1;
  wire dir_0_1;
  wire [9:0]in_0_1;
  wire load_0_1;
  wire [9:0]piso_0_out;
  wire piso_0_serial_out;
  wire rst_0_1;
  wire serial_in_0_1;

  assign clk_in1_0_1 = clk_in1_0;
  assign dir_0_1 = dir_0;
  assign in_0_1 = in_0[9:0];
  assign load_0_1 = load_0;
  assign out_0[9:0] = piso_0_out;
  assign rst_0_1 = rst_0;
  assign serial_in_0_1 = serial_in_0;
  assign serial_out_0 = piso_0_serial_out;
  design_1_clk_wiz_0_0 clk_wiz_0
       (.clk_in1(clk_in1_0_1),
        .clk_out1(clk_wiz_0_clk_out1));
  design_1_piso_0_0 piso_0
       (.clk(clk_wiz_0_clk_out1),
        .dir(dir_0_1),
        .in(in_0_1),
        .load(load_0_1),
        .out(piso_0_out),
        .rst(rst_0_1),
        .serial_in(serial_in_0_1),
        .serial_out(piso_0_serial_out));
endmodule
