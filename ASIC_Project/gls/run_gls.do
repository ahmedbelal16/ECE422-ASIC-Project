# Gate-level simulation : directed testbench
vlib work

# copy of the standard cells without the 2 lines that drive the cells own reset pins (RN , SN)
# (they keep the reset at X from time 0 , so rx_data is not cleared)
set LIB /home/ICer/ASIC/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Verilog/NangateOpenCellLibrary.v
exec sed -e {/ng_xbuf(RN, RNx/d} -e {/ng_xbuf(SN, SNx/d} $LIB > NangateOpenCellLibrary_gls.v

# standard cells , gate-level netlist , testbench
vlog -timescale 1ns/1ps NangateOpenCellLibrary_gls.v
vlog -timescale 1ns/1ps ../syn/outputs/Top_module.v
vlog Top_module_tb.v

# -sdfmax : slow-corner delays from the synthesis SDF file
vsim -voptargs=+acc -sdfmax /Top_module_tb/Top_module_ins=../syn/outputs/Top_module.sdf work.Top_module_tb

add wave -divider TX
add wave /Top_module_tb/clk /Top_module_tb/rst_n /Top_module_tb/tx_start
add wave -radix hex /Top_module_tb/tx_data
add wave -label TX_state_1 /Top_module_tb/Top_module_ins/TX_ins_current_state_reg_1_/Q
add wave -label TX_state_0 /Top_module_tb/Top_module_ins/TX_ins_current_state_reg_0_/Q
add wave /Top_module_tb/tx_busy
add wave -radix hex /Top_module_tb/tx_link_out /Top_module_tb/expected_link
add wave -divider RX
add wave -radix hex /Top_module_tb/rx_link_in
add wave /Top_module_tb/rx_valid /Top_module_tb/rx_error
add wave -radix hex /Top_module_tb/rx_data /Top_module_tb/expected_data

run -all
wave zoom full
