set design Top_module
set_app_var search_path "/home/ICer/ASIC/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM \
../rtl"



########################### target/link library #############################
set_app_var link_library "* NangateOpenCellLibrary_ss0p95v125c.db"
set_app_var target_library "NangateOpenCellLibrary_ss0p95v125c.db"

define_design_lib work -path ./work

analyze -library work -format verilog {parity_gen.v TX.v RX.v Top_module.v}
elaborate $design -lib work
current_design $design
check_design

source ./cons/cons.tcl

report_clock
check_timing 
report_design

link

#Clock gating : use the clock gate cells of the library (CLKGATE)
set_clock_gating_style -sequential_cell latch -positive_edge_logic {integrated}
compile_ultra -gate_clock

report_area > ./reports/synth_area.rpt
report_cell > ./reports/synth_cells.rpt
report_qor > ./reports/synth_qor.rpt
report_resources > ./reports/synth_resources.rpt
report_timing -max_paths 10 > ./reports/synth_timing.rpt
report_power > ./reports/synth_power.rpt
report_timing -delay_type min > ./reports/synth_timing_hold.rpt
report_clock_gating > ./reports/synth_clk_gating.rpt


define_name_rules no_case -case_insensitive
change_names -rule no_case -hierarchy
change_names -rule verilog -hierarchy

#Saves timing constraints (clock, delays, uncertainty, etc.)
write_sdc outputs/${design}.sdc

set verilogout_no_tri true
set verilogout_equation false

#Saves the synthesized gate-level Verilog netlist
write -hierarchy -format verilog -output outputs/${design}.v

#Saves the synthesized design in Synopsys DDC format
write -f ddc -hierarchy -output outputs/${design}.ddc

#Timing delay information
write_sdf outputs/${design}.sdf

start_gui


