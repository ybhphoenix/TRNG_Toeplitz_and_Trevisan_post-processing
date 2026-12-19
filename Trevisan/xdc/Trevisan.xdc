# Standalone Trevisan core on xc7a100tcsg324-1. One 512-bit input and
# one 953-bit seed per cycle. The constraint covers internal paths.
# The parent design provides the clock buffer and all physical I/O.
create_clock -name clk -period 4.300 [get_ports clk]
set_property HD.CLK_SRC BUFGCTRL_X0Y0 [get_ports clk]
