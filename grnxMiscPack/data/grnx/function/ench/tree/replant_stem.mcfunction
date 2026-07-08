# 2x2 sapling species
$clear @s minecraft:$(t_sapling) 4

# tree/log/stem/detect already determined exactly which of the 4 corner orientations the mined block was (recorded in ench.tree.work.corner by tag_corner_N)
# try at that footprint first
execute if data storage grnx:storage ench.tree.work{corner:1} if block ~ ~-1 ~ #minecraft:dirt if block ~1 ~-1 ~ #minecraft:dirt if block ~ ~-1 ~1 #minecraft:dirt if block ~1 ~-1 ~1 #minecraft:dirt run return run function grnx:ench/tree/replant_stem_place_1 with storage grnx:storage ench.tree.current
execute if data storage grnx:storage ench.tree.work{corner:2} if block ~ ~-1 ~ #minecraft:dirt if block ~-1 ~-1 ~ #minecraft:dirt if block ~ ~-1 ~1 #minecraft:dirt if block ~-1 ~-1 ~1 #minecraft:dirt run return run function grnx:ench/tree/replant_stem_place_2 with storage grnx:storage ench.tree.current
execute if data storage grnx:storage ench.tree.work{corner:3} if block ~ ~-1 ~ #minecraft:dirt if block ~1 ~-1 ~ #minecraft:dirt if block ~ ~-1 ~-1 #minecraft:dirt if block ~1 ~-1 ~-1 #minecraft:dirt run return run function grnx:ench/tree/replant_stem_place_3 with storage grnx:storage ench.tree.current
execute if data storage grnx:storage ench.tree.work{corner:4} if block ~ ~-1 ~ #minecraft:dirt if block ~-1 ~-1 ~ #minecraft:dirt if block ~ ~-1 ~-1 #minecraft:dirt if block ~-1 ~-1 ~-1 #minecraft:dirt run return run function grnx:ench/tree/replant_stem_place_4 with storage grnx:storage ench.tree.current

# fall back to just trying to place the saplings anywhere valid if the original stem position failed somehow
execute if block ~ ~-1 ~ #minecraft:dirt if block ~1 ~-1 ~ #minecraft:dirt if block ~ ~-1 ~1 #minecraft:dirt if block ~1 ~-1 ~1 #minecraft:dirt run return run function grnx:ench/tree/replant_stem_place_1 with storage grnx:storage ench.tree.current
execute if block ~ ~-1 ~ #minecraft:dirt if block ~-1 ~-1 ~ #minecraft:dirt if block ~ ~-1 ~1 #minecraft:dirt if block ~-1 ~-1 ~1 #minecraft:dirt run return run function grnx:ench/tree/replant_stem_place_2 with storage grnx:storage ench.tree.current
execute if block ~ ~-1 ~ #minecraft:dirt if block ~1 ~-1 ~ #minecraft:dirt if block ~ ~-1 ~-1 #minecraft:dirt if block ~1 ~-1 ~-1 #minecraft:dirt run return run function grnx:ench/tree/replant_stem_place_3 with storage grnx:storage ench.tree.current
execute if block ~ ~-1 ~ #minecraft:dirt if block ~-1 ~-1 ~ #minecraft:dirt if block ~ ~-1 ~-1 #minecraft:dirt if block ~-1 ~-1 ~-1 #minecraft:dirt run return run function grnx:ench/tree/replant_stem_place_4 with storage grnx:storage ench.tree.current

