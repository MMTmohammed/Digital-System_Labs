-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.1 (lin64) Build 2552052 Fri May 24 14:47:09 MDT 2019
-- Date        : Fri Nov 13 09:57:04 2026
-- Host        : mhmt-TM1701 running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode funcsim
--               /home/mhmt/Documents/Projects/Digital-System_Labs/10bit_Bidirectional_PISO_Shift_Register/10bit_Bidirectional_PISO_Shift_Register.srcs/sources_1/bd/design_1/ip/design_1_piso_0_0/design_1_piso_0_0_sim_netlist.vhdl
-- Design      : design_1_piso_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_piso_0_0_piso is
  port (
    \out\ : out STD_LOGIC_VECTOR ( 9 downto 0 );
    serial_out : out STD_LOGIC;
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    \in\ : in STD_LOGIC_VECTOR ( 9 downto 0 );
    load : in STD_LOGIC;
    dir : in STD_LOGIC;
    serial_in : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_piso_0_0_piso : entity is "piso";
end design_1_piso_0_0_piso;

architecture STRUCTURE of design_1_piso_0_0_piso is
  signal \^out\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal p_0_in : STD_LOGIC_VECTOR ( 9 downto 0 );
begin
  \out\(9 downto 0) <= \^out\(9 downto 0);
\out[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \in\(0),
      I1 => load,
      I2 => \^out\(1),
      I3 => dir,
      I4 => serial_in,
      O => p_0_in(0)
    );
\out[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \in\(1),
      I1 => load,
      I2 => \^out\(2),
      I3 => dir,
      I4 => \^out\(0),
      O => p_0_in(1)
    );
\out[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \in\(2),
      I1 => load,
      I2 => \^out\(3),
      I3 => dir,
      I4 => \^out\(1),
      O => p_0_in(2)
    );
\out[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \in\(3),
      I1 => load,
      I2 => \^out\(4),
      I3 => dir,
      I4 => \^out\(2),
      O => p_0_in(3)
    );
\out[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \in\(4),
      I1 => load,
      I2 => \^out\(5),
      I3 => dir,
      I4 => \^out\(3),
      O => p_0_in(4)
    );
\out[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \in\(5),
      I1 => load,
      I2 => \^out\(6),
      I3 => dir,
      I4 => \^out\(4),
      O => p_0_in(5)
    );
\out[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \in\(6),
      I1 => load,
      I2 => \^out\(7),
      I3 => dir,
      I4 => \^out\(5),
      O => p_0_in(6)
    );
\out[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \in\(7),
      I1 => load,
      I2 => \^out\(8),
      I3 => dir,
      I4 => \^out\(6),
      O => p_0_in(7)
    );
\out[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \in\(8),
      I1 => load,
      I2 => \^out\(9),
      I3 => dir,
      I4 => \^out\(7),
      O => p_0_in(8)
    );
\out[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \in\(9),
      I1 => load,
      I2 => serial_in,
      I3 => dir,
      I4 => \^out\(8),
      O => p_0_in(9)
    );
\out_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => p_0_in(0),
      Q => \^out\(0)
    );
\out_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => p_0_in(1),
      Q => \^out\(1)
    );
\out_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => p_0_in(2),
      Q => \^out\(2)
    );
\out_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => p_0_in(3),
      Q => \^out\(3)
    );
\out_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => p_0_in(4),
      Q => \^out\(4)
    );
\out_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => p_0_in(5),
      Q => \^out\(5)
    );
\out_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => p_0_in(6),
      Q => \^out\(6)
    );
\out_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => p_0_in(7),
      Q => \^out\(7)
    );
\out_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => p_0_in(8),
      Q => \^out\(8)
    );
\out_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => rst,
      D => p_0_in(9),
      Q => \^out\(9)
    );
serial_out_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \^out\(0),
      I1 => dir,
      I2 => \^out\(9),
      O => serial_out
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_piso_0_0 is
  port (
    rst : in STD_LOGIC;
    clk : in STD_LOGIC;
    load : in STD_LOGIC;
    dir : in STD_LOGIC;
    serial_in : in STD_LOGIC;
    \in\ : in STD_LOGIC_VECTOR ( 9 downto 0 );
    \out\ : out STD_LOGIC_VECTOR ( 9 downto 0 );
    serial_out : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_piso_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_piso_0_0 : entity is "design_1_piso_0_0,piso,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_piso_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_piso_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_piso_0_0 : entity is "piso,Vivado 2019.1";
end design_1_piso_0_0;

architecture STRUCTURE of design_1_piso_0_0 is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, PHASE 0.000, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute X_INTERFACE_PARAMETER of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.design_1_piso_0_0_piso
     port map (
      clk => clk,
      dir => dir,
      \in\(9 downto 0) => \in\(9 downto 0),
      load => load,
      \out\(9 downto 0) => \out\(9 downto 0),
      rst => rst,
      serial_in => serial_in,
      serial_out => serial_out
    );
end STRUCTURE;
