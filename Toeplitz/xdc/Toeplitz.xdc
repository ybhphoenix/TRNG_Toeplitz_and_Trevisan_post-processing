# Timing constraints for the standalone Toeplitz core on xc7a100tcsg324-1.
# Use a 4.545 ns clock (about 220 MHz) for placement and routing.
create_clock -name core -period 4.545 [get_ports clk]


# Use a reference clock buffer for out-of-context timing analysis.
# When integrating this core, use the clock and I/O constraints of the parent design.
set_property HD.CLK_SRC BUFGCTRL_X0Y0 [get_ports clk]
