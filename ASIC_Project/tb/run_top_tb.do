# run_top_tb.do - QuestaSim: compile the whole design + Top_module_tb, run, show waves
#   In QuestaSim: cd to the Design_Code folder, then:  do run_top_tb.do
vlib work
vlog parity_gen.v TX.v RX.v Top_module.v Top_module_tb.v
vsim -voptargs=+acc work.Top_module_tb
add wave -divider TX
add wave /Top_module_tb/clk /Top_module_tb/rst_n /Top_module_tb/tx_start
add wave -radix hex /Top_module_tb/tx_data
add wave /Top_module_tb/Top_module_ins/TX_ins/current_state
add wave /Top_module_tb/tx_busy
add wave -radix hex /Top_module_tb/tx_link_out
add wave -divider RX
add wave -radix hex /Top_module_tb/rx_link_in
add wave /Top_module_tb/Top_module_ins/RX_ins/current_state
add wave -radix binary /Top_module_tb/Top_module_ins/RX_ins/S
add wave /Top_module_tb/Top_module_ins/RX_ins/word_err
add wave /Top_module_tb/rx_valid /Top_module_tb/rx_error
add wave -radix hex /Top_module_tb/rx_data
run -all
wave zoom full
