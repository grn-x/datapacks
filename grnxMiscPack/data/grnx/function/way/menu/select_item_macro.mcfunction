#$tellraw @s {"nbt":"way.data[$(iter)]","storage":"grnx:storage"}

#macro into the correct data index and extract the target positions for the teleport
$data modify storage grnx:storage way.teleport.t_x set from storage grnx:storage way.data[$(iter)].w_px
$data modify storage grnx:storage way.teleport.t_y set from storage grnx:storage way.data[$(iter)].w_py
$data modify storage grnx:storage way.teleport.t_z set from storage grnx:storage way.data[$(iter)].w_pz

$data modify storage grnx:storage way.teleport.t_name set from storage grnx:storage way.data[$(iter)].w_name

$data modify storage grnx:storage way.teleport.dimension set from storage grnx:storage way.data[$(iter)].w_dimension




#use position to test and or verify position