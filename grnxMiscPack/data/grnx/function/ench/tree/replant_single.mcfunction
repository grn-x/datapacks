# macro for 1x1 species
$clear @s minecraft:$(t_sapling) 1
$execute if score grnx.ench.tree.nether grnx.const matches 0 if block ~ ~-1 ~ #minecraft:dirt run setblock ~ ~ ~ minecraft:$(t_sapling)
$execute if score grnx.ench.tree.nether grnx.const matches 1 if block ~ ~-1 ~ #grnx:nether_soil run setblock ~ ~ ~ minecraft:$(t_sapling)
