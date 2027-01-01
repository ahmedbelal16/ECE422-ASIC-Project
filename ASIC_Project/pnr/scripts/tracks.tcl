## Define Metal Direction ###
## Pitches and widths are taken from tf ##

set_attribute [get_layers metal1]  routing_direction horizontal
set_attribute [get_layers metal2]  routing_direction vertical
set_attribute [get_layers metal3]  routing_direction horizontal
set_attribute [get_layers metal4]  routing_direction vertical
set_attribute [get_layers metal5]  routing_direction horizontal
set_attribute [get_layers metal6]  routing_direction vertical
set_attribute [get_layers metal7]  routing_direction horizontal
set_attribute [get_layers metal8]  routing_direction vertical
set_attribute [get_layers metal9]  routing_direction horizontal
set_attribute [get_layers metal10] routing_direction vertical

## Cell site ##
set_attribute [get_site_defs unit] is_default true
set_attribute [get_site_defs unit] symmetry Y
