## CLOCK
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name sys_clk [get_ports clk]

## RESET - SW0
set_property PACKAGE_PIN V17 [get_ports rst]
set_property IOSTANDARD LVCMOS33 [get_ports rst]

## LOAD - SW1
set_property PACKAGE_PIN V16 [get_ports load]
set_property IOSTANDARD LVCMOS33 [get_ports load]

## DIRECTION - SW2
set_property PACKAGE_PIN W16 [get_ports dir]
set_property IOSTANDARD LVCMOS33 [get_ports dir]

## INPUT SWITCHES - SW3 to SW6
set_property PACKAGE_PIN W17 [get_ports {in[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {in[0]}]

set_property PACKAGE_PIN W15 [get_ports {in[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {in[1]}]

set_property PACKAGE_PIN V15 [get_ports {in[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {in[2]}]

set_property PACKAGE_PIN W14 [get_ports {in[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {in[3]}]

## OUTPUT LEDs - LED0 to LED3
set_property PACKAGE_PIN U16 [get_ports {out[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {out[0]}]

set_property PACKAGE_PIN E19 [get_ports {out[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {out[1]}]

set_property PACKAGE_PIN U19 [get_ports {out[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {out[2]}]

set_property PACKAGE_PIN V19 [get_ports {out[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {out[3]}]