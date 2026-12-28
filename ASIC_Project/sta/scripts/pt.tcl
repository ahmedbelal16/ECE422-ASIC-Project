# PrimeTime Multi-Corner STA Script for Top_module (Post-Synthesis Netlist)

set design       "Top_module"
set netlist_file "../syn/outputs/Top_module.v"
set cons_file    "../syn/outputs/Top_module.sdc"
set LIB_PATH     "/home/ICer/ASIC/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

sh rm -rf pt_reports
sh mkdir pt_reports

# Flat list: every 3 elements are {Corner_Tag  DB_Filename  Operating_Condition}
set corners {
    SS_125C  NangateOpenCellLibrary_ss0p95v125c.db  slow
    SS_m40C  NangateOpenCellLibrary_ss0p95vn40c.db  worst_low
    TT_25C   NangateOpenCellLibrary_tt1p1v25c.db    typical
    FF_0C    NangateOpenCellLibrary_ff1p25v0c.db    fast
    FF_m40C  NangateOpenCellLibrary_ff1p25vn40c.db  low_temp
}

foreach {tag db_file op_cond} $corners {

    # 1. Load single-corner Liberty DB
    set search_path    [list . $LIB_PATH]
    set target_library [list $db_file]
    set link_library   [list * $db_file]

    # 2. Read synthesized gate-level netlist and link
    read_verilog $netlist_file
    current_design $design
    link_design

    # 3. Set corner operating conditions
    set_operating_conditions $op_cond

    # 4. Apply timing constraints (ideal clock + uncertainty, wire-load delays)
    source $cons_file

    # 5. Update timing and check constraint coverage
    check_timing -verbose > ./pt_reports/${design}_${tag}_check_timing.rpt

    # 6. Generate Setup (max) and Hold (min) timing reports
    report_timing -delay_type max -max_paths 10 -slack_lesser_than 10 > ./pt_reports/${design}_${tag}_setup.rpt
    report_timing -delay_type min -max_paths 10 -slack_lesser_than 10 > ./pt_reports/${design}_${tag}_hold.rpt

    # 7. Summary: worst slack and number of violating paths (setup and hold)
    report_global_timing > ./pt_reports/${design}_${tag}_summary.rpt

    # 8. Clear this corner from memory before the next one
    remove_design -all

}

exit
