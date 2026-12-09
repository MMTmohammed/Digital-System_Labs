// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.1 (lin64) Build 2552052 Fri May 24 14:47:09 MDT 2019
// Date        : Fri Nov 13 09:57:04 2026
// Host        : mhmt-TM1701 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode funcsim
//               /home/mhmt/Documents/Projects/Digital-System_Labs/10bit_Bidirectional_PISO_Shift_Register/10bit_Bidirectional_PISO_Shift_Register.srcs/sources_1/bd/design_1/ip/design_1_piso_0_0/design_1_piso_0_0_sim_netlist.v
// Design      : design_1_piso_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_piso_0_0,piso,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "piso,Vivado 2019.1" *) 
(* NotValidForBitStream *)
module design_1_piso_0_0
   (rst,
    clk,
    load,
    dir,
    serial_in,
    in,
    out,
    serial_out);
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0" *) input clk;
  input load;
  input dir;
  input serial_in;
  input [9:0]in;
  output [9:0]out;
  output serial_out;

  wire clk;
  wire dir;
  wire [9:0]in;
  wire load;
  wire [9:0]out;
  wire rst;
  wire serial_in;
  wire serial_out;

  design_1_piso_0_0_piso inst
       (.clk(clk),
        .dir(dir),
        .in(in),
        .load(load),
        .out(out),
        .rst(rst),
        .serial_in(serial_in),
        .serial_out(serial_out));
endmodule

(* ORIG_REF_NAME = "piso" *) 
module design_1_piso_0_0_piso
   (out,
    serial_out,
    clk,
    rst,
    in,
    load,
    dir,
    serial_in);
  output [9:0]out;
  output serial_out;
  input clk;
  input rst;
  input [9:0]in;
  input load;
  input dir;
  input serial_in;

  wire clk;
  wire dir;
  wire [9:0]in;
  wire load;
  wire [9:0]out;
  wire [9:0]p_0_in;
  wire rst;
  wire serial_in;
  wire serial_out;

  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \out[0]_i_1 
       (.I0(in[0]),
        .I1(load),
        .I2(out[1]),
        .I3(dir),
        .I4(serial_in),
        .O(p_0_in[0]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \out[1]_i_1 
       (.I0(in[1]),
        .I1(load),
        .I2(out[2]),
        .I3(dir),
        .I4(out[0]),
        .O(p_0_in[1]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \out[2]_i_1 
       (.I0(in[2]),
        .I1(load),
        .I2(out[3]),
        .I3(dir),
        .I4(out[1]),
        .O(p_0_in[2]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \out[3]_i_1 
       (.I0(in[3]),
        .I1(load),
        .I2(out[4]),
        .I3(dir),
        .I4(out[2]),
        .O(p_0_in[3]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \out[4]_i_1 
       (.I0(in[4]),
        .I1(load),
        .I2(out[5]),
        .I3(dir),
        .I4(out[3]),
        .O(p_0_in[4]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \out[5]_i_1 
       (.I0(in[5]),
        .I1(load),
        .I2(out[6]),
        .I3(dir),
        .I4(out[4]),
        .O(p_0_in[5]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \out[6]_i_1 
       (.I0(in[6]),
        .I1(load),
        .I2(out[7]),
        .I3(dir),
        .I4(out[5]),
        .O(p_0_in[6]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \out[7]_i_1 
       (.I0(in[7]),
        .I1(load),
        .I2(out[8]),
        .I3(dir),
        .I4(out[6]),
        .O(p_0_in[7]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \out[8]_i_1 
       (.I0(in[8]),
        .I1(load),
        .I2(out[9]),
        .I3(dir),
        .I4(out[7]),
        .O(p_0_in[8]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    \out[9]_i_1 
       (.I0(in[9]),
        .I1(load),
        .I2(serial_in),
        .I3(dir),
        .I4(out[8]),
        .O(p_0_in[9]));
  FDCE \out_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(p_0_in[0]),
        .Q(out[0]));
  FDCE \out_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(p_0_in[1]),
        .Q(out[1]));
  FDCE \out_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(p_0_in[2]),
        .Q(out[2]));
  FDCE \out_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(p_0_in[3]),
        .Q(out[3]));
  FDCE \out_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(p_0_in[4]),
        .Q(out[4]));
  FDCE \out_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(p_0_in[5]),
        .Q(out[5]));
  FDCE \out_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(p_0_in[6]),
        .Q(out[6]));
  FDCE \out_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(p_0_in[7]),
        .Q(out[7]));
  FDCE \out_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(p_0_in[8]),
        .Q(out[8]));
  FDCE \out_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(p_0_in[9]),
        .Q(out[9]));
  LUT3 #(
    .INIT(8'hB8)) 
    serial_out_INST_0
       (.I0(out[0]),
        .I1(dir),
        .I2(out[9]),
        .O(serial_out));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

endmodule
`endif
