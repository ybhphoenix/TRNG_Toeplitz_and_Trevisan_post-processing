# Build Trevisan with Vivado 2018.3.
#     vivado -mode batch -source Trevisan.tcl
#
# Keep src/ and xdc/ next to this script. The script writes five reports
# and summary.txt to build/ beside it. The core has no board pin assignments.
# Power estimates use the default switching activity.

set root [file dirname [file normalize [info script]]]
set out [file join $root build]
set part xc7a100tcsg324-1
set origin_dir $root
set project_name Trevisan
set frame_cycles 1

# Retain the source path and project name options of the original script.
if {[info exists ::origin_dir_loc]} {
    set origin_dir $::origin_dir_loc
}
if {[info exists ::user_project_name]} {
    set project_name $::user_project_name
}
for {set i 0} {$i < $::argc} {incr i} {
    set option [lindex $::argv $i]
    switch -exact -- $option {
        --origin_dir - --project_name {
            if {[incr i] >= $::argc} {
                error "Missing value for $option"
            }
            if {$option eq "--origin_dir"} {
                set origin_dir [lindex $::argv $i]
            } else {
                set project_name [lindex $::argv $i]
            }
        }
        --help {
            puts {vivado -mode batch -source Trevisan.tcl -tclargs [--origin_dir <path>] [--project_name <name>]}
            puts "The script builds the design in memory and writes the reports to $out."
            return
        }
        default {error "Unknown option $option"}
    }
}

set inputs {}
foreach name {datasel dot Trevisan} {
    lappend inputs [file normalize [file join $origin_dir src $name.sv]]
}
set xdc [file normalize [file join $origin_dir xdc Trevisan.xdc]]
foreach path [concat $inputs [list $xdc]] {
    if {![file isfile $path]} {
        error "Missing input file $path"
    }
}

file mkdir $out

create_project $project_name -in_memory -part $part
read_verilog -sv $inputs
read_xdc $xdc
synth_design -top Trevisan -part $part -mode out_of_context
foreach {bus count} {datain 512 total_seed 953 dataout 8} {
    if {[llength [get_ports [format {%s[*]} $bus]]] != $count} {
        error "Unexpected port width for $bus. Expected $count bits."
    }
}
set target_ns [get_property PERIOD [get_clocks clk]]
opt_design
place_design
route_design

# Report the routed design at the original clock period.
report_utilization -file [file join $out utilization.rpt]
report_timing_summary -max_paths 5 -file [file join $out timing.rpt]
report_power -file [file join $out power.rpt]
set setup [get_property SLACK [get_timing_paths -setup -max_paths 1]]
set hold  [get_property SLACK [get_timing_paths -hold -max_paths 1]]

# Estimate the limiting period of this routed design from the setup slack.
# Check it to 1 ps resolution. Only the in-memory clock changes here.
set trial_ps [expr {round(1000.0 * ($target_ns - $setup))}]
for {set attempt 0} {$attempt < 3} {incr attempt} {
    set trial_ns [format %.3f [expr {$trial_ps / 1000.0}]]
    create_clock -name clk -period $trial_ns [get_ports clk]
    set trial_setup [get_property SLACK [get_timing_paths -setup -max_paths 1]]
    if {$trial_setup >= 0} {
        break
    }
    incr trial_ps
}
set trial_hold [get_property SLACK [get_timing_paths -hold -max_paths 1]]
report_timing_summary -max_paths 5 -file [file join $out timing_limit.rpt]
report_power -file [file join $out power_limit.rpt]
create_clock -name clk -period $target_ns [get_ports clk]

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

set summary [open [file join $out summary.txt] w]
foreach channel [list stdout $summary] {
    puts $channel "Trevisan on $part, out-of-context implementation"
    puts $channel "Nominal clock (timing.rpt and power.rpt)"
    puts $channel [format "  %.3f ns, %.3f MHz, setup %s ns, hold %s ns, %s" \
        $target_ns [expr {1000.0 / $target_ns}] $setup $hold \
        [timing_verdict [file join $out timing.rpt]]]
    puts $channel "Estimated setup limit (timing_limit.rpt and power_limit.rpt)"
    puts $channel [format "  %.3f ns, %.3f MHz, setup %s ns, hold %s ns, %s" \
        $trial_ns [expr {1000.0 / $trial_ns}] $trial_setup $trial_hold \
        [timing_verdict [file join $out timing_limit.rpt]]]
    puts $channel [format "  Output rate at the setup limit: %.3f Mbit/s" \
        [expr {8000.0 / ($trial_ns * $frame_cycles)}]]
    puts $channel "See utilization.rpt for resource usage."
    puts $channel "Power estimates use default switching activity."
}
close $summary
puts "Reports are in $out"
