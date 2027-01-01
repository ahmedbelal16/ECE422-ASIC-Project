# PrimeTime Multi-Corner STA Script for Top_module (Post-Layout Netlist)

set design           "Top_module"
set netlist_file     "./output/${design}.v"
set cons_file        "../syn/cons/cons.tcl"
set LIB_PATH         "/home/ICer/ASIC/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

# Same values used in ICC2 (scripts/int_design.tcl)
set hold_uncertainty "0.08"
set clk_driver       "BUF_X16"

# Extracted wires : slow corner and fast corner
set spef_slow        "./output/${design}_SS_125C.rc_slow_125.spef"
set spef_fast        "./output/${design}_FF_m40C.rc_fast_-40.spef"

sh rm -rf pt_reports
sh mkdir pt_reports

# Flat list: every 4 elements are {Corner_Tag  DB_Filename  Operating_Condition  SPEF_File}
set corners "
    SS_125C  NangateOpenCellLibrary_ss0p95v125c.db  slow       $spef_slow
    SS_m40C  NangateOpenCellLibrary_ss0p95vn40c.db  worst_low  $spef_slow
    TT_25C   NangateOpenCellLibrary_tt1p1v25c.db    typical    $spef_slow
    FF_0C    NangateOpenCellLibrary_ff1p25v0c.db    fast       $spef_fast
    FF_m40C  NangateOpenCellLibrary_ff1p25vn40c.db  low_temp   $spef_fast
"

foreach {tag db_file op_cond spef_file} $corners {

    # 1. Load single-corner Liberty DB
    set search_path    [list . $LIB_PATH]
    set target_library [list $db_file]
    set link_library   [list * $db_file]

    # 2. Read post-layout gate-level netlist and link
    read_verilog $netlist_file
    current_design $design
    link_design

    # 3. Set corner operating conditions
    set_operating_conditions $op_cond

    # 4. Read the extracted wire R and C of this corner
    read_parasitics -format spef $spef_file
    report_annotated_parasitics -check
    sh cp parasitics_command.log ./pt_reports/${design}_${tag}_parasitics.rpt

    # 5. Apply timing constraints, with the real clock tree delay
    source $cons_file
    set_clock_uncertainty -hold $hold_uncertainty [get_clocks clk]
    set_driving_cell -lib_cell $clk_driver -pin Z [get_ports clk]
    set_propagated_clock [get_clocks clk]

    # 6. The input and output delays get the same clock delay as our registers (as in ICC2)
    set clk_delay [get_attribute [get_timing_paths -from [all_registers -clock_pins]] startpoint_clock_latency]
    set_clock_latency $clk_delay [get_clocks clk]
    set_propagated_clock [get_ports clk]
    echo "Clock tree delay at $tag = $clk_delay ns"

    # 7. Update timing and check constraint coverage
    update_timing
    check_timing -verbose > ./pt_reports/${design}_${tag}_check_timing.rpt

    # 8. Generate Setup (max) and Hold (min) timing reports
    report_timing -delay_type max -max_paths 10 -slack_lesser_than 10 > ./pt_reports/${design}_${tag}_setup.rpt
    report_timing -delay_type min -max_paths 10 -slack_lesser_than 10 > ./pt_reports/${design}_${tag}_hold.rpt

    # 9. Summary: worst slack, number of violating paths, and all the violations
    report_global_timing > ./pt_reports/${design}_${tag}_summary.rpt
    report_constraint -all_violators > ./pt_reports/${design}_${tag}_violations.rpt

    # 10. Clear this corner from memory before the next one
    remove_design -all

}

exit
