##############################################
########### 1. DESIGN SETUP ##################
##############################################
set_host_options -max_cores 4

sh date

##################### INT Design #####################
source ./scripts/int_design.tcl

#Start clean : delete the old design and the old reports (ndm is not deleted, it has the library)
sh rm -rf ./${design}.dlib rpt output
sh mkdir -p rpt output

#create lib
create_lib ./${design}.dlib \
-technology $tf \
-ref_libs $ndm_files

#For checking
report_ref_libs

#Read Netlist
read_verilog -top $design $import_netlists
link_block

source ./scripts/tracks.tcl
connect_pg_net -automatic

#MCMM
source ./scripts/scenario.tcl

##For Checking
report_scenarios
report_parasitic_parameters
report_pvt > rpt/import_pvt.rpt

save_block -as ${design}_imported


##############################################
########### 2. Floorplan #####################
##############################################
initialize_floorplan \
    -core_utilization $core_utilization \
    -side_ratio $side_ratio \
    -core_offset $core_offset

#There is no scan chain in the design
set_app_options -name place.coarse.continue_on_missing_scandef -value true

#Place ports
set_ignored_layers -min_routing_layer $min_metal_routing -max_routing_layer $max_metal_routing
create_placement -floorplan
set_block_pin_constraints -self -allowed_layers $metal_ports
place_pins -self
check_pin_placement -self > rpt/fp_pins.rpt

save_block -as ${design}_fp


##################################################
########### 3. POWER NETWORK #####################
##################################################
remove_pg_patterns -all
remove_pg_strategies -all

#Ring around the core
create_pg_ring_pattern ring_pat \
    -horizontal_layer metal7 -horizontal_width $ring_width -horizontal_spacing $ring_space \
    -vertical_layer metal8 -vertical_width $ring_width -vertical_spacing $ring_space
    
set_pg_strategy ring_strat -core \
    -pattern "{name: ring_pat} {nets: {$pwr $gnd}} {offset: {$ring_offset $ring_offset}}"

#Vertical straps, they reach the edge of the block to make the VDD and VSS pins
create_pg_mesh_pattern mesh_pat \
    -parameters {w p o} \
    -layers {{{vertical_layer: metal8} {width: @w} {spacing: interleaving} {pitch: @p} {offset: @o} {trim: true}}}
    
set_pg_strategy mesh_strat -core \
    -pattern "{name: mesh_pat} {nets: {$pwr $gnd}} {parameters: {$strap_width $strap_pitch $strap_offset}}" \
    -extension {{stop: design_boundary_and_generate_pin}}

#Create std rail
create_pg_std_cell_conn_pattern std_rail_conn -layers $std_rail_layer

set_pg_strategy std_rail -core \
    -pattern "{name: std_rail_conn} {nets: {$pwr $gnd}}" \
    -extension {{stop: outermost_ring}}

compile_pg -strategies {ring_strat mesh_strat std_rail}

#Tap cells
create_tap_cells -lib_cell [get_lib_cells $tapcell_ref] -distance 30 -pattern every_other_row
connect_pg_net -automatic

check_pg_connectivity

save_block -as ${design}_power


##############################################
########### 4. Placement #####################
##############################################
puts "start_place"

set_app_options -name opt.common.user_instance_name_prefix -value "PLACE_"

#Tie cells for the pins connected to a constant
set_attribute [get_lib_cells "$tie_low $tie_high"] dont_touch false
set_lib_cell_purpose -include optimization [get_lib_cells "$tie_low $tie_high"]

#Spare cells : their inputs are connected to 0, and the tool must not remove them
add_spare_cells -cell_name spareCells -lib_cell $spare_cells -num_instances $count_spare
set spare_cells_to_bePlaced [get_cells *spareCells*]
spread_spare_cells -cells $spare_cells_to_bePlaced

add_tie_cells \
    -objects $spare_cells_to_bePlaced \
    -tie_low_lib_cells [get_lib_cells $tie_low] \
    -tie_high_lib_cells [get_lib_cells $tie_high]
    
set_dont_touch $spare_cells_to_bePlaced

# Pre-placement check
check_design -checks pre_placement_stage

#MEGA COMMAND: PLACE Optimization
place_opt

connect_pg_net -automatic
save_block -as ${design}_placed

#Checking
check_legality -verbose > rpt/place_legality.rpt
check_pg_drc > rpt/place_pg_drc.rpt
check_pg_connectivity > rpt/place_pg_connectivity.rpt
report_utilization > rpt/place_util.rpt
report_qor -summary > rpt/place_qor_sum.rpt
report_congestion > rpt/place_congestion.rpt
report_design > rpt/place_area_info.rpt
report_global_timing > rpt/place_global_timing.rpt
report_power -scenarios $WC_scenario > rpt/place_power.rpt

#checking IR Drop after Placement
analyze_power_plan -voltage 0.95 -power_budget $power_budget -use_terminals_as_pads -nets "$pwr $gnd" > rpt/place_ir_drop.rpt

puts "finish_place"


##############################################
########### 5. CTS       #####################
##############################################
puts "start_cts"

set_app_options -name cts.common.user_instance_name_prefix -value "CTS_"
set_app_options -name opt.common.user_instance_name_prefix -value "CTS_"
set_app_options -name time.remove_clock_reconvergence_pessimism -value true

#Specify clock cells and hold cells
set_lib_cell_purpose -exclude cts  [get_lib_cells */*]
set_lib_cell_purpose -include cts  [get_lib_cells $clk_cells]
set_lib_cell_purpose -exclude hold [get_lib_cells */*]
set_lib_cell_purpose -include hold [get_lib_cells $holdfix_ref]

set_clock_tree_options -corners [all_corners] -target_skew $target_skew

#Clock limits
set_app_options -name cts.common.max_fanout -value $clk_max_fanout
foreach s "$WC_scenario $BC_scenario" {
    current_scenario $s
    set_driving_cell -lib_cell $clk_driver -pin Z [get_ports clk]
    set_max_transition  -clock_path $clk_max_trans [get_clocks clk]
    set_max_capacitance -clock_path $clk_max_cap   [get_clocks clk]
}
current_scenario $WC_scenario

#NDR : clock wires with double width and double spacing
create_routing_rule clk_NDR \
    -widths   {metal3 0.14 metal4 0.28 metal5 0.28} \
    -spacings {metal3 0.14 metal4 0.28 metal5 0.28}
set_clock_routing_rules -net_type root     -rules clk_NDR -min_routing_layer metal3 -max_routing_layer metal5
set_clock_routing_rules -net_type internal -rules clk_NDR -min_routing_layer metal3 -max_routing_layer metal5

# Pre-CTS checks
check_design -checks pre_clock_tree_stage
report_clock_settings
report_clock_routing_rules

#MEGA COMMAND: CLK Optimization
# 1. Build the clock tree
clock_opt -from build_clock -to build_clock

# 2. The skew is calculated now, so hold needs only a small margin
foreach s "$WC_scenario $BC_scenario" {
    current_scenario $s
    set_clock_uncertainty -hold $hold_uncertainty [get_clocks clk]
}
current_scenario $WC_scenario

# 3. Route the clock, then fix setup and hold
clock_opt -from route_clock -to final_opto

connect_pg_net -automatic
save_block -as ${design}_cts

#Checking
report_timing -nosplit -max_paths 20 -input_pins -capacitance -transition_time -nets -delay_type max -path_type full_clock_expanded -scenarios [all_scenarios] > rpt/cts_total_S_worst.rpt
report_timing -nosplit -max_paths 20 -input_pins -capacitance -transition_time -nets -delay_type min -path_type full_clock_expanded -scenarios [all_scenarios] > rpt/cts_total_H_worst.rpt
report_clock_qor -type summary > rpt/cts_clock_qor_summary.rpt
report_clock_qor -type area > rpt/cts_clk_repeaters.rpt
report_congestion > rpt/cts_congestion.rpt
check_legality -verbose > rpt/cts_legality.rpt
report_utilization > rpt/cts_util.rpt
report_qor -summary > rpt/cts_qor_sum.rpt
report_global_timing > rpt/cts_global_timing.rpt

puts "finish_cts"


##############################################
########### 6. Routing   #####################
##############################################
puts "start_route"

set_app_options -name opt.common.user_instance_name_prefix -value "ROUTE_"
set_app_options -name route.global.timing_driven -value true
set_app_options -name route.track.timing_driven  -value true
set_app_options -name route.detail.timing_driven -value true

#Crosstalk : include the coupling between the wires in the timing, and reduce it during the routing
set_app_options -name extract.enable_coupling_cap -value true
set_app_options -name time.si_enable_analysis -value true
set_app_options -name route.global.crosstalk_driven -value true
set_app_options -name route.track.crosstalk_driven  -value true

# Pre-route checks
check_design -checks pre_route_stage
check_routability

#Global Route - Track Assignment - Detail Route
route_auto
save_block -as ${design}_route_auto

#MEGA COMMAND: Route Optimization
route_opt

connect_pg_net -automatic
save_block -as ${design}_route

#Checking
report_timing -nosplit -max_paths 20 -input_pins -capacitance -transition_time -nets -delay_type max -path_type full_clock_expanded -scenarios [all_scenarios] > rpt/route_total_S_worst.rpt
report_timing -nosplit -max_paths 20 -input_pins -capacitance -transition_time -nets -delay_type min -path_type full_clock_expanded -scenarios [all_scenarios] > rpt/route_total_H_worst.rpt
check_routes > rpt/route_drcs.rpt
check_lvs -max_errors 0 -report_floating_pins true > rpt/route_check_lvs.rpt
report_utilization > rpt/route_util.rpt
report_qor -summary > rpt/route_qor_sum.rpt
report_global_timing > rpt/route_global_timing.rpt

puts "finish_route"


##############################################
########### 7. Finishing #####################
##############################################
create_stdcell_fillers -lib_cells [get_lib_cells $std_fillers]
connect_pg_net -automatic

#Redundant vias : two vias instead of one where there is space
add_redundant_vias

#Repair the routing if the fillers or the new vias made any violation
route_detail -incremental true

#Final Reporting ##################################################
report_qor > rpt/final_qor.rpt
report_qor -summary > rpt/final_qor_sum.rpt
report_global_timing > rpt/final_global_timing.rpt
report_clock_qor -type summary > rpt/final_clock_qor_summary.rpt

report_timing -nosplit -max_paths 20 -input_pins -capacitance -transition_time -nets -delay_type max -path_type full_clock_expanded -scenarios [all_scenarios] > rpt/final_total_S_worst.rpt
report_timing -nosplit -max_paths 20 -input_pins -capacitance -transition_time -nets -delay_type min -path_type full_clock_expanded -scenarios [all_scenarios] > rpt/final_total_H_worst.rpt

check_routes > rpt/final_drcs.rpt
check_lvs -max_errors 0 -report_floating_pins true > rpt/final_check_lvs.rpt
check_legality -verbose > rpt/final_legality.rpt
check_pg_drc > rpt/final_check_pg_drc.rpt
check_pg_connectivity > rpt/final_check_pg_connectivity.rpt
analyze_power_plan -voltage 0.95 -power_budget $power_budget -use_terminals_as_pads -nets "$pwr $gnd" > rpt/final_ir_drop.rpt

report_utilization > rpt/final_util.rpt
report_design > rpt/final_area_info.rpt
report_power -scenarios $WC_scenario > rpt/final_power.rpt

save_block -as ${design}_final

#Final Output ##################################################
source ./scripts/vout.tcl

save_block
save_lib
exit
