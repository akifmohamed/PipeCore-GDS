# ============================================
# PipeCore-GDS: Synthesis Script for Yosys
# Person A: Nandhika
# ============================================

# Read the Verilog RTL
read_verilog rtl/alu_pipeline.v

# Set the top module
synth -top alu_pipeline

# Map flip-flops to Sky130 cells
dfflibmap -liberty /home/nandhika/sky130_lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Map combinational logic to Sky130 cells
abc -liberty /home/nandhika/sky130_lib/sky130_fd_sc_hd__tt_025C_1v80.lib

# Generate statistics
stat

# Write the synthesized netlist
write_verilog synth/netlist/alu_pipeline_synth.v

# Write synthesis report
tee -o synth/synth_report.txt stat
