############################# Library setup #############################
# Builds the ICC2 library (NDM) from the LEF, the .db files and the technology file
# Run it one time from the pnr folder : icc2_lm_shell -f scripts/lib.tcl | tee lib.log

set lib_name NangateOpenCellLibrary
set sc_dir   "/home/ICer/ASIC/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12"
set tech_file "$sc_dir/tech/techfile/milkyway/FreePDK45_10m.tf"
set lef_file  "$sc_dir/lib/Back_End/lef/${lib_name}.macro.lef"
set db_dir    "$sc_dir/lib/Front_End/Liberty/NLDM"

file mkdir ./ndm
file delete -force ./ndm/${lib_name}.ndm

#The LEF and the technology file use different names for the same site (0.19 x 1.4)
#Make a copy of the LEF with the name of the technology file (unit)
exec sed "s/FreePDK45_38x28_10R_NP_162NW_34O/unit/" $lef_file > ./ndm/${lib_name}_unit.lef

#In the technology file, the layer via5 has no closing bracket, and ICC2 does not accept it
#Make a copy of it with the missing bracket (added before the layer metal6)
exec sed "/^Layer.*metal6/i \}" $tech_file > ./ndm/FreePDK45_10m.tf

############################# Create workspace #############################
create_workspace $lib_name -flow normal -technology ./ndm/FreePDK45_10m.tf

#Metal directions, same as the PDK : odd layers horizontal, even layers vertical
set_attribute [get_layers {metal1 metal3 metal5 metal7 metal9}]  routing_direction horizontal
set_attribute [get_layers {metal2 metal4 metal6 metal8 metal10}] routing_direction vertical

#Keep the TAP cell : it is only in the LEF because it has no timing
catch {set_app_options -name lib.workspace.keep_all_physical_cells -value true}

############################# Read the library #############################
#Timing and power, 5 corners
read_db [list \
    $db_dir/${lib_name}_ss0p95v125c.db \
    $db_dir/${lib_name}_ss0p95vn40c.db \
    $db_dir/${lib_name}_tt1p1v25c.db \
    $db_dir/${lib_name}_ff1p25v0c.db \
    $db_dir/${lib_name}_ff1p25vn40c.db ]

#Cell size and pins
read_lef ./ndm/${lib_name}_unit.lef

############################# Check and save #############################
check_workspace
report_workspace
commit_workspace -output ./ndm/${lib_name}.ndm

exit
