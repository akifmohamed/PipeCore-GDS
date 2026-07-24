# ============================================
# PipeCore-GDS: Timing Constraints (SDC)
# Clock: 10ns period = 100 MHz
# ============================================

create_clock -name clk -period 10 [get_ports clk]
set_clock_uncertainty 0.5 [get_clocks clk]
set_input_delay 2.0 -clock clk [all_inputs]
set_output_delay 2.0 -clock clk [all_outputs]
set_clock_transition 0.1 [get_clocks clk]
set_input_transition 0.5 [all_inputs]
set_load 0.05 [all_outputs]

# NOTE: set_fix_hold removed — it is a PrimeTime command, not valid in OpenROAD.
# OpenLane/OpenROAD fixes hold violations AUTOMATICALLY during CTS + post-route.
