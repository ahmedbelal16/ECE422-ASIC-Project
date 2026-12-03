# run_auto_tb.do - QuestaSim: compile the whole design + Top_module_auto_tb, run, show waves
#   In QuestaSim:  do E:/ASU_ENG/Semester_7/ASIC/Project/Design_Code/run_auto_tb.do
# compile from the folder of this .do file, whatever QuestaSim's current folder is
set DIR [file dirname [file normalize [info script]]]
vlib work
vlog $DIR/parity_gen.v $DIR/TX.v $DIR/RX.v $DIR/Top_module.v $DIR/Top_module_auto_tb.v
vsim -voptargs=+acc work.Top_module_auto_tb
add wave -divider FILE
add wave -radix unsigned /Top_module_auto_tb/line
add wave -divider TX
add wave /Top_module_auto_tb/clk /Top_module_auto_tb/rst_n /Top_module_auto_tb/tx_start
add wave -radix hex /Top_module_auto_tb/tx_data
add wave /Top_module_auto_tb/tx_busy
add wave -radix hex /Top_module_auto_tb/tx_link_out /Top_module_auto_tb/expected_link
add wave -divider RX
add wave -radix hex /Top_module_auto_tb/rx_link_in
add wave -radix binary /Top_module_auto_tb/Top_module_ins/RX_ins/S
add wave /Top_module_auto_tb/rx_valid /Top_module_auto_tb/rx_error
add wave -radix hex /Top_module_auto_tb/rx_data /Top_module_auto_tb/expected_data
run -all
wave zoom full
