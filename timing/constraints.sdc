# ============================================
# PipeCore-GDS: Timing Constraints (SDC)
# Person A: Nandhika
# Clock: 10ns period = 100 MHz
# ============================================

# Define the clock
create_clock -name clk -period 10 [get_ports clk]

# Set clock uncertainty (jitter + skew margin)
set_clock_uncertainty 0.5 [get_clocks clk]

# Set input delay
set_input_delay 2.0 -clock clk [all_inputs]

# Set output delay
set_output_delay 2.0 -clock clk [all_outputs]

# Set clock transition (rise/fall time)
set_clock_transition 0.1 [get_clocks clk]

# Set input transition
set_input_transition 0.5 [all_inputs]

# Set load on outputs
set_load 0.05 [all_outputs]

# ============================================
# HOLD FIXING (added by Person A)
# ============================================
# Tell the tool to fix hold violations by inserting delay buffers
# This will be used during PnR (Place & Route) by OpenLane
set_fix_hold [all_clocks]
