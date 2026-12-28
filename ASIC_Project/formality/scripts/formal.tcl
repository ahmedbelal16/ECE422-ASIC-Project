set design Top_module

set_app_var search_path "/home/ICer/ASIC/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"
read_db -technology_library [list NangateOpenCellLibrary_ss0p95v125c.db]
set_svf ../syn/default.svf

read_verilog -container r {../rtl/parity_gen.v ../rtl/TX.v ../rtl/RX.v ../rtl/Top_module.v}
set_top r:/WORK/${design}

read_verilog -container i ../syn/outputs/${design}.v
set_top i:/WORK/${design}

#The netlist has clock gating cells
set verification_clock_gate_hold_mode low

match

set successful [verify]
if {!$successful} {
diagnose
analyze_points -failing
}

report_status > formality_verification_result.rpt
