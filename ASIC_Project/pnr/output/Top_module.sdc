################################################################################
#
# Design name:  Top_module
#
# Created by icc2 write_sdc on Fri Jan  1 04:46:23 2027
#
################################################################################

set sdc_version 2.1
set_units -time ns -resistance MOhm -capacitance fF -voltage V -current mA

################################################################################
#
# Units
# time_unit               : 1e-09
# resistance_unit         : 1000000
# capacitive_load_unit    : 1e-15
# voltage_unit            : 1
# current_unit            : 0.001
# power_unit              : 1e-09
################################################################################


# Mode: func
# Corner: SS_125C
# Scenario: func_SS_125C

# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 2
create_clock -name clk -period 1.7 -waveform {0 0.85} [get_ports {clk}]
set_propagated_clock [get_clocks {clk}]
# /mnt/hgfs/Files/ASIC_Project/pnr/scripts/scenario.tcl, line 29
set_voltage 0.95 -object_list {VDD}
# /mnt/hgfs/Files/ASIC_Project/pnr/scripts/scenario.tcl, line 29
set_voltage 0 -object_list {VSS}
# Set latency for io paths.
# -origin user
set_clock_latency 0.0919986 [get_clocks {clk}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {clk}]
set_clock_uncertainty -setup 0.35 [get_clocks {clk}]
set_clock_uncertainty -hold 0.08 [get_clocks {clk}]
# /mnt/hgfs/Files/ASIC_Project/pnr/scripts/pnr.tcl, line 176
set_driving_cell -lib_cell BUF_X16 -pin Z [get_ports {clk}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rst_n}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_start}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_data[10]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_data[9]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_data[8]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_data[7]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_data[6]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_data[5]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_data[4]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_data[3]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_data[2]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_data[1]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_data[0]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_busy}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[14]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[13]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[12]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[11]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[10]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[9]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[8]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[7]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[6]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[5]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[4]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[3]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[2]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[1]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {tx_link_out[0]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[14]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[13]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[12]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[11]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[10]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[9]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[8]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[7]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[6]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[5]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[4]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[3]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[2]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[1]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 3
set_input_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_link_in[0]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_data[10]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_data[9]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_data[8]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_data[7]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_data[6]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_data[5]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_data[4]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_data[3]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_data[2]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_data[1]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_data[0]}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_valid}]
# /mnt/hgfs/Files/ASIC_Project/syn/cons/cons.tcl, line 4
set_output_delay -clock [get_clocks {clk}] 0.34 [get_ports {rx_error}]
set_max_transition 0.3 [get_clocks {clk}] -clock_path
