set period 1.7
create_clock -name clk -period $period -waveform [list 0 [expr $period/2.0]] [get_ports clk]
set_input_delay [expr 0.2*$period] -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay [expr 0.2*$period] -clock [get_clocks clk] [all_outputs]
set_clock_uncertainty 0.35 [get_clocks]

