remove_corners -all
remove_modes -all
remove_scenarios -all

read_parasitic_tech -tlup $icc2rc_tech_cmax -layermap $itf_tluplus_map -name rc_slow
read_parasitic_tech -tlup $icc2rc_tech_cmin -layermap $itf_tluplus_map -name rc_fast

create_mode $mode
current_mode $mode

foreach corner "$slow $fast" {

    create_corner $corner
    current_corner $corner
    set_process_number 1.0 -corners $corner

    if {$corner == $slow} {
        create_scenario -name $WC_scenario -mode $mode -corner $corner
        set_temperature 125 -corners $corner
        set_voltage 0.95 -corners $corner -object_list [get_supply_nets $pwr]
        set_parasitic_parameters -corners $corner -late_spec rc_slow -early_spec rc_slow
    } elseif {$corner == $fast} {
        create_scenario -name $BC_scenario -mode $mode -corner $corner
        set_temperature -40 -corners $corner
        set_voltage 1.25 -corners $corner -object_list [get_supply_nets $pwr]
        set_parasitic_parameters -corners $corner -late_spec rc_fast -early_spec rc_fast
    }
    set_voltage 0.0 -corners $corner -object_list [get_supply_nets $gnd]
}

#Constraints : the clock is shared by the two scenarios (same mode),
#but the input delay, output delay and uncertainty must be set in each one
current_scenario $WC_scenario
source $cons

current_scenario $BC_scenario
set_input_delay  [expr 0.2*$period] -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay [expr 0.2*$period] -clock [get_clocks clk] [all_outputs]
set_clock_uncertainty 0.35 [get_clocks clk]

#Slow : setup and hold , Fast : hold only
set_scenario_status $WC_scenario -none -active true -setup true -hold true -max_transition true -max_capacitance true -leakage_power true -dynamic_power true
set_scenario_status $BC_scenario -none -active true -setup false -hold true
current_scenario $WC_scenario
