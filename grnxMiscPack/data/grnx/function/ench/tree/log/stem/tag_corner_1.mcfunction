# Record which corner pattern matched so replant_stem can plant sapling at the exact
# mined footprint instead of guessing based on which candidate footprint sits on dirt.
data modify storage grnx:storage ench.tree.work.corner set value 1
execute if data storage grnx:storage ench.tree.settings{debug:1b} run tellraw @a [{"text":"[tree debug][tag_corner_1] matched (current-layer 3-corner pattern)","color":"aqua"}]
execute positioned ~1 ~ ~ summon marker if function grnx:ench/tree/fill/log_marker_tag run function grnx:ench/tree/fill/log_detect_main
execute positioned ~ ~ ~1 summon marker if function grnx:ench/tree/fill/log_marker_tag run function grnx:ench/tree/fill/log_detect_main
execute positioned ~1 ~ ~1 summon marker if function grnx:ench/tree/fill/log_marker_tag run function grnx:ench/tree/fill/log_detect_main
