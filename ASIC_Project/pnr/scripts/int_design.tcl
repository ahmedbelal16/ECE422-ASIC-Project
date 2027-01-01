##############################################################
# Common design settings
##############################################################
### design information
set design "Top_module"

### Design Data ###############################################

### design data directory
set GL_dir  "../syn/outputs"
set pdk_dir "/home/ICer/ASIC/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12"

### gate level netlist and constraints
set import_netlists "${GL_dir}/${design}.v"
set cons            "../syn/cons/cons.tcl"

### tech file and library (made by lib.tcl)
set tf        "./ndm/FreePDK45_10m.tf"
set ndm_files "./ndm/NangateOpenCellLibrary.ndm"

### wire resistance and capacitance
set icc2rc_tech_cmax "${pdk_dir}/tech/rcxt/FreePDK45_10m_Cmax.tlup"
set icc2rc_tech_cmin "${pdk_dir}/tech/rcxt/FreePDK45_10m_Cmin.tlup"
set itf_tluplus_map  "${pdk_dir}/tech/rcxt/FreePDK45_10m.map"

### GDS
set gds_map "${pdk_dir}/tech/strmout/FreePDK45_10m_gdsout.map"
set gds_lib "${pdk_dir}/lib/Back_End/gds/NangateOpenCellLibrary.gds"

### scenarios : slow for setup, fast for hold
set mode "func"
set slow "SS_125C"
set fast "FF_m40C"
set WC_scenario "func_SS_125C"
set BC_scenario "func_FF_m40C"

### FloorPlan ###############################################
set core_utilization "0.9"
set side_ratio       "1 1"
set core_offset      "3"

### layers for ports
set metal_ports "metal3 metal4 metal5 metal6"

### Power nets
set pwr "VDD"
set gnd "VSS"

### PowerPlanning ###########################################
#Ring : metal7 (horizontal) and metal8 (vertical)
set ring_width  "0.6"
set ring_space  "0.4"
set ring_offset "0.8"

#Vertical straps on metal8
set strap_width  "0.4"
set strap_pitch  "8"
set strap_offset "4"

set std_rail_layer "metal1"
set tapcell_ref    "*/TAP"

#IR drop : total power from rpt/final_power.rpt, in mW
set power_budget "0.089"

### Placement ###############################################
set min_metal_routing "metal2"
set max_metal_routing "metal6"
set tie_low   "*/LOGIC0_X1"
set tie_high  "*/LOGIC1_X1"

#Spare cells : 2 of each type (small cells, to keep the area low)
set spare_cells "*/NAND2_X1 */NOR2_X1"
set count_spare "2"

### CTS #####################################################
set clk_cells       "*/CLKBUF_X1 */CLKBUF_X2 */CLKBUF_X3 */CLKGATE_X1 */CLKGATE_X2 */CLKGATE_X4"
set holdfix_ref     "*/BUF_X1 */BUF_X2 */CLKBUF_X1"
set target_skew     "0.05"

#Clock limits (each clock gate drives 11 flip-flops, so the maximum fanout is 12)
set clk_driver      "BUF_X16"
set clk_max_trans   "0.3"
set clk_max_cap     "300"
set clk_max_fanout  "12"

#Hold uncertainty after the clock tree (setup stays 0.35, from cons.tcl)
set hold_uncertainty "0.08"

### ChipFinish ##############################################
set std_fillers "*/FILLCELL_X32 */FILLCELL_X16 */FILLCELL_X8 */FILLCELL_X4 */FILLCELL_X2 */FILLCELL_X1"

##############################################################
# END
##############################################################
