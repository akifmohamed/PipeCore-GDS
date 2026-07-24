# ============================================
# PipeCore-GDS: Static Timing Analysis Script
# Person A: Nandhika
# ============================================

# Read the synthesized netlist
read_verilog synth/netlist/alu_pipeline_synth.v

# Read the Liberty file (cell library)
read_liberty /home/nandhika/sky130_lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Link the top module
link_design alu_pipeline

# Read the SDC constraints
read_sdc timing/constraints.sdc

# Report setup timing (max delay analysis)
puts "=========================================="
puts "SETUP TIMING ANALYSIS (Max Delay)"
puts "=========================================="
report_checks -path_delay max -group_count 10 -fields {slew cap delay arrival}
report_tns

# Report hold timing (min delay analysis)
puts "=========================================="
puts "HOLD TIMING ANALYSIS (Min Delay)"
puts "=========================================="
report_checks -path_delay min -group_count 10 -fields {slew cap delay arrival}

# Report clock skew
puts "=========================================="
puts "CLOCK SKEW"
puts "=========================================="
report_clock_skew

puts "=========================================="
puts "STA COMPLETE"
puts "=========================================="
