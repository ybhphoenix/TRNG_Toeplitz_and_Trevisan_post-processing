# Build the standalone Toeplitz core with Vivado (tested with 2018.3).
# From a Vivado command shell, run
#     vivado -mode batch -source Toeplitz.tcl
#
# Keep src/ and xdc/ next to this script. The script writes the
# implementation checkpoints, reports and summary.txt to build/ beside it.
# This is an out-of-context core. A board design must supply its own I/O.
# Power reports use Vivado default switching activity.

set root [file dirname [file normalize [info script]]]
set out  [file join $root build]
set part xc7a100tcsg324-1
set xdc  [file join $root xdc Toeplitz.xdc]

set rtl {}
foreach name {gf_forward gf_seed_serial gf_mul7 gf_inverse gf_table Toeplitz} {
    lappend rtl [file join $root src $name.sv]
}
foreach path [concat $rtl [list $xdc]] {
    if {![file isfile $path]} {
        error "Missing input file $path"
    }
}
file mkdir $out

# Read only the six RTL files. Vivado supplies the RAM32M primitive.
set_param general.maxThreads 1
if {![catch {get_param synth.maxThreads}]} {
    set_param synth.maxThreads 1
}
read_verilog -sv $rtl
read_xdc $xdc
synth_design -top Toeplitz -part $part -mode out_of_context \
    -flatten_hierarchy rebuilt -directive RuntimeOptimized \
    -resource_sharing off -no_srlextract
write_checkpoint -force [file join $out synth.dcp]
report_utilization -file [file join $out synth_utilization.rpt]

# Keep the XDC as the single source of the implementation clock period.
set target_ns [get_property PERIOD [get_clocks core]]
set_param general.maxThreads 3
opt_design
place_design
write_checkpoint -force [file join $out placed.dcp]
report_timing_summary -max_paths 3 -file [file join $out placed_timing.rpt]
route_design

# Try post-route physical optimization only while setup timing fails.
foreach directive {AggressiveExplore Explore} {
    set slack [get_property SLACK [get_timing_paths -setup -max_paths 1]]
    if {$slack >= 0} {
        break
    }
    puts "Post-route optimization ($directive), setup slack $slack ns"
    phys_opt_design -directive $directive
}

# Save the final placement and routing at the original clock period.
write_checkpoint -force [file join $out routed.dcp]
report_route_status -file [file join $out route_status.rpt]
report_utilization -file [file join $out utilization.rpt]
report_utilization -hierarchical -hierarchical_depth 3 -file [file join $out hierarchy.rpt]
report_timing_summary -max_paths 5 -file [file join $out timing.rpt]
report_power -file [file join $out power.rpt]
set setup [get_property SLACK [get_timing_paths -setup -max_paths 1]]
set hold  [get_property SLACK [get_timing_paths -hold -max_paths 1]]

# Estimate the limiting period of this routed design from the setup slack.
# Check it to 1 ps resolution. Only the in-memory clock changes here.
set trial_ps [expr {round(1000.0 * ($target_ns - $setup))}]
for {set attempt 0} {$attempt < 3} {incr attempt} {
    set trial_ns [format %.3f [expr {$trial_ps / 1000.0}]]
    create_clock -name core -period $trial_ns [get_ports clk]
    set trial_setup [get_property SLACK [get_timing_paths -setup -max_paths 1]]
    if {$trial_setup >= 0} {
        break
    }
    incr trial_ps
}
set trial_hold [get_property SLACK [get_timing_paths -hold -max_paths 1]]
report_timing_summary -max_paths 5 -file [file join $out timing_limit.rpt]
report_power -file [file join $out power_limit.rpt]
create_clock -name core -period $target_ns [get_ports clk]

# Read the overall timing verdict, including hold and pulse-width checks.
proc timing_verdict {path} {
    set fh [open $path r]
    set text [read $fh]
    close $fh
    if {[string first "All user specified timing constraints are met" $text] >= 0} {
        return PASS
    }
    if {[string first "Timing constraints are not met" $text] >= 0} {
        return FAIL
    }
    return "See [file tail $path]"
}

# One 1728-bit output every nine clocks gives 192 output bits per clock.
set summary [open [file join $out summary.txt] w]
foreach channel [list stdout $summary] {
    puts $channel "Toeplitz on $part, out-of-context implementation"
    puts $channel "Nominal clock (timing.rpt and power.rpt)"
    puts $channel [format "  %.3f ns, %.3f MHz, setup %s ns, hold %s ns, %s" \
        $target_ns [expr {1000.0 / $target_ns}] $setup $hold \
        [timing_verdict [file join $out timing.rpt]]]
    puts $channel "Setup limit (timing_limit.rpt and power_limit.rpt)"
    puts $channel [format "  %.3f ns, %.3f MHz, setup %s ns, hold %s ns, %s" \
        $trial_ns [expr {1000.0 / $trial_ns}] $trial_setup $trial_hold \
        [timing_verdict [file join $out timing_limit.rpt]]]
    puts $channel [format "  Output at the trial clock if timing passes = %.3f Gbit/s" \
        [expr {192.0 / $trial_ns}]]
    puts $channel "See utilization.rpt for resources and route_status.rpt for routing."
    puts $channel "Power estimates use default switching activity."
}
close $summary
puts "Reports and checkpoints are in $out"
