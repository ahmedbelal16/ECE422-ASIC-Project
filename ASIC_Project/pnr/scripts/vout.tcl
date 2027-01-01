##############################################
########### Final Output #####################
##############################################
change_names -rules verilog -hierarchy

#Netlist : without fillers and taps for PrimeTime, and with the power pins
write_verilog -exclude {scalar_wire_declarations leaf_module_declarations end_cap_cells well_tap_cells filler_cells pad_spacer_cells physical_only_cells cover_cells supply_statements pg_netlist} -hierarchy all ./output/${design}.v
write_verilog -exclude {scalar_wire_declarations leaf_module_declarations empty_modules} -hierarchy all ./output/${design}_pg.v
write_sdc -output ./output/${design}.sdc

#SPEF Files
foreach corner "$slow $fast" {
    write_parasitics -output ./output/${design}_${corner} -corner $corner
}

#GDS : the cell layouts are merged from the library
#It runs in /tmp, because ICC2 cannot make its temporary files in the shared folder
set pnr_dir [pwd]
sh rm -rf /tmp/${design}_gds
sh mkdir -p /tmp/${design}_gds
cd /tmp/${design}_gds
write_gds -hierarchy design_lib -long_names \
    -layer_map $gds_map -layer_map_format icc_default \
    -merge_files $gds_lib \
    /tmp/${design}_gds/${design}.gds
cd $pnr_dir
sh cp /tmp/${design}_gds/${design}.gds ./output/${design}.gds
