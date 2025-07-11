


set_property PACKAGE_PIN E3 [get_ports clk_0]
set_property IOSTANDARD LVCMOS33 [get_ports clk_0]
set_property PACKAGE_PIN D9 [get_ports reset_0]
set_property IOSTANDARD LVCMOS33 [get_ports reset_0]
set_property PACKAGE_PIN A9 [get_ports rx_0]
set_property PACKAGE_PIN D10 [get_ports tx_0]
set_property IOSTANDARD LVCMOS33 [get_ports rx_0]
set_property IOSTANDARD LVCMOS33 [get_ports tx_0]

create_clock -period 10.000 -name clk_0 -waveform {0.000 5.000} -add [get_ports clk_0]
set_property C_CLK_INPUT_FREQ_HZ 100000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets clk_0_IBUF_BUFG]
