# FPGA_GCLK1 - Counter input clk
set_property PACKAGE_PIN Y18 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

# S4 - Counter input rst_n
set_property PACKAGE_PIN B21 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]

# LED0~LED7 - Counter output (active high)
set_property PACKAGE_PIN M22 [get_ports {out[0]}]
set_property PACKAGE_PIN N22 [get_ports {out[1]}]
set_property PACKAGE_PIN L21 [get_ports {out[2]}]
set_property PACKAGE_PIN K21 [get_ports {out[3]}]
set_property PACKAGE_PIN K22 [get_ports {out[4]}]
set_property PACKAGE_PIN J22 [get_ports {out[5]}]
set_property PACKAGE_PIN H22 [get_ports {out[6]}]
set_property PACKAGE_PIN M21 [get_ports {out[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {out[*]}]

# 50 MHz system clock constraint (period: 20 ns)
create_clock -period 20.000 -name sys_clk [get_ports clk]

# FPGA configuration bank voltage
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
