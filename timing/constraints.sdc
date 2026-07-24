# ============================================
# PipeCore-GDS: Timing Constraints (SDC)
# Person A: Nandhika
# Clock: 10ns period = 100 MHz
# ============================================

# Define the clock
# -name clk: name of the clock
# -period 10: clock period is 10ns (100 MHz)
# [get_ports clk]: the clock is on the 'clk' port
create_clock -name clk -period 10 [get_ports clk]

# Set clock uncertainty (jitter + skew margin)
# In real chips, the clock isn't perfect — we add 0.5ns margin
set_clock_uncertainty 0.5 [get_clocks clk]

# Set input delay
# Inputs arrive 2ns after the clock edge (external delay)
set_input_delay 2.0 -clock clk [remove_from_collection [all_inputs] [get_ports clk]]

# Set output delay
# Outputs must be ready 2ns before the next clock edge
set_output_delay 2.0 -clock clk [all_outputs]

# Set clock transition (rise/fall time)
set_clock_transition 0.1 [get_clocks clk]

# Set input transition
set_input_transition 0.5 [remove_from_collection [all_inputs] [get_ports clk]]

# Set load on outputs
set_load 0.05 [all_outputs]
