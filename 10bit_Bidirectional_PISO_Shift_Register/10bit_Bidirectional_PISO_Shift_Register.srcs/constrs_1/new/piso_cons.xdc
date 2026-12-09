## ============================================================
## 10-bit Bidirectional PISO Shift Register
## Board: Basys 3 (Artix-7 XC7A35T)
## ============================================================

## CLOCK: 100 MHz
set_property -dict {PACKAGE_PIN W5 IOSTANDARD LVCMOS33} [get_ports clk]
create_clock -name sys_clk -period 10.000 [get_ports clk]

## PUSH BUTTONS
set_property -dict {PACKAGE_PIN U18 IOSTANDARD LVCMOS33} [get_ports rst]   ;# BTNC
set_property -dict {PACKAGE_PIN T18 IOSTANDARD LVCMOS33} [get_ports load]  ;# BTNU

## CONTROL SWITCHES
set_property -dict {PACKAGE_PIN R3 IOSTANDARD LVCMOS33} [get_ports dir]        ;# SW10
set_property -dict {PACKAGE_PIN T1 IOSTANDARD LVCMOS33} [get_ports serial_in]  ;# SW11

## PARALLEL INPUT: SW0 - SW9
set_property -dict {PACKAGE_PIN V17 IOSTANDARD LVCMOS33} [get_ports {in[0]}]
set_property -dict {PACKAGE_PIN V16 IOSTANDARD LVCMOS33} [get_ports {in[1]}]
set_property -dict {PACKAGE_PIN W16 IOSTANDARD LVCMOS33} [get_ports {in[2]}]
set_property -dict {PACKAGE_PIN W17 IOSTANDARD LVCMOS33} [get_ports {in[3]}]
set_property -dict {PACKAGE_PIN W15 IOSTANDARD LVCMOS33} [get_ports {in[4]}]
set_property -dict {PACKAGE_PIN V15 IOSTANDARD LVCMOS33} [get_ports {in[5]}]
set_property -dict {PACKAGE_PIN W14 IOSTANDARD LVCMOS33} [get_ports {in[6]}]
set_property -dict {PACKAGE_PIN W13 IOSTANDARD LVCMOS33} [get_ports {in[7]}]
set_property -dict {PACKAGE_PIN V2  IOSTANDARD LVCMOS33} [get_ports {in[8]}]
set_property -dict {PACKAGE_PIN T3  IOSTANDARD LVCMOS33} [get_ports {in[9]}]

## DIO 0 - DIO 3
set_property -dict {PACKAGE_PIN J1 IOSTANDARD LVCMOS33} [get_ports {out[0]}]
set_property -dict {PACKAGE_PIN L2 IOSTANDARD LVCMOS33} [get_ports {out[1]}]
set_property -dict {PACKAGE_PIN J2 IOSTANDARD LVCMOS33} [get_ports {out[2]}]
set_property -dict {PACKAGE_PIN G2 IOSTANDARD LVCMOS33} [get_ports {out[3]}]

## DIO 8 - DIO 11
set_property -dict {PACKAGE_PIN H1 IOSTANDARD LVCMOS33} [get_ports {out[4]}]
set_property -dict {PACKAGE_PIN K2 IOSTANDARD LVCMOS33} [get_ports {out[5]}]
set_property -dict {PACKAGE_PIN H2 IOSTANDARD LVCMOS33} [get_ports {out[6]}]
set_property -dict {PACKAGE_PIN G3 IOSTANDARD LVCMOS33} [get_ports {out[7]}]


## SERIAL OUTPUT: LED10
set_property -dict {PACKAGE_PIN W3 IOSTANDARD LVCMOS33} [get_ports serial_out]