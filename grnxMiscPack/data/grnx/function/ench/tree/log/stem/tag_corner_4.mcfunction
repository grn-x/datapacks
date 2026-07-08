data modify storage grnx:storage ench.tree.work.corner set value 4
execute if data storage grnx:storage ench.tree.settings{debug:1b} run tellraw @a [{"text":"[tree debug][tag_corner_4] matched (current-layer 3-corner pattern)","color":"aqua"}]
execute positioned ~-1 ~ ~ summon marker if function grnx:ench/tree/fill/log_marker_tag run function grnx:ench/tree/fill/log_detect_main
execute positioned ~ ~ ~-1 summon marker if function grnx:ench/tree/fill/log_marker_tag run function grnx:ench/tree/fill/log_detect_main
execute positioned ~-1 ~ ~-1 summon marker if function grnx:ench/tree/fill/log_marker_tag run function grnx:ench/tree/fill/log_detect_main
