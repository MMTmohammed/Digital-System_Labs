-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.1 (lin64) Build 2552052 Fri May 24 14:47:09 MDT 2019
-- Date        : Fri Nov 13 09:57:04 2026
-- Host        : mhmt-TM1701 running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode synth_stub
--               /home/mhmt/Documents/Projects/Digital-System_Labs/10bit_Bidirectional_PISO_Shift_Register/10bit_Bidirectional_PISO_Shift_Register.srcs/sources_1/bd/design_1/ip/design_1_piso_0_0/design_1_piso_0_0_stub.vhdl
-- Design      : design_1_piso_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_piso_0_0 is
  Port ( 
    rst : in STD_LOGIC;
    clk : in STD_LOGIC;
    load : in STD_LOGIC;
    dir : in STD_LOGIC;
    serial_in : in STD_LOGIC;
    \in\ : in STD_LOGIC_VECTOR ( 9 downto 0 );
    \out\ : out STD_LOGIC_VECTOR ( 9 downto 0 );
    serial_out : out STD_LOGIC
  );

end design_1_piso_0_0;

architecture stub of design_1_piso_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "rst,clk,load,dir,serial_in,\in\[9:0],\out\[9:0],serial_out";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "piso,Vivado 2019.1";
begin
end;
