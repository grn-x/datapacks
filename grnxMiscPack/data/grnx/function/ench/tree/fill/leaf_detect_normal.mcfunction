# recursive BFS over normal leaves using the 'distance' blockstate as a pre-computed distance field
# each marker stores its own distance score, and only follows neighbours whose distance is exactly parent+1

# Step 1: read this leaf's distance blockstate into @s's own score slot
scoreboard players set @s grnx.const 0
execute if block ~ ~ ~ #minecraft:leaves[distance=1] run scoreboard players set @s grnx.const 1
execute if block ~ ~ ~ #minecraft:leaves[distance=2] run scoreboard players set @s grnx.const 2
execute if block ~ ~ ~ #minecraft:leaves[distance=3] run scoreboard players set @s grnx.const 3
execute if block ~ ~ ~ #minecraft:leaves[distance=4] run scoreboard players set @s grnx.const 4
execute if block ~ ~ ~ #minecraft:leaves[distance=5] run scoreboard players set @s grnx.const 5
execute if block ~ ~ ~ #minecraft:leaves[distance=6] run scoreboard players set @s grnx.const 6
execute if block ~ ~ ~ #minecraft:leaves[distance=7] run scoreboard players set @s grnx.const 7

# Step 2: fan out to all 6 face-adjacent neighbours
execute positioned ~1 ~ ~ if block ~ ~ ~ #minecraft:leaves[persistent=false] unless entity @e[type=marker,tag=grnx.ench.tree.leaf,distance=..0.1] if function grnx:ench/tree/fill/leaf_check_distance summon marker if function grnx:ench/tree/fill/leaf_marker_tag run function grnx:ench/tree/fill/leaf_detect_normal
execute positioned ~-1 ~ ~ if block ~ ~ ~ #minecraft:leaves[persistent=false] unless entity @e[type=marker,tag=grnx.ench.tree.leaf,distance=..0.1] if function grnx:ench/tree/fill/leaf_check_distance summon marker if function grnx:ench/tree/fill/leaf_marker_tag run function grnx:ench/tree/fill/leaf_detect_normal
execute positioned ~ ~ ~1 if block ~ ~ ~ #minecraft:leaves[persistent=false] unless entity @e[type=marker,tag=grnx.ench.tree.leaf,distance=..0.1] if function grnx:ench/tree/fill/leaf_check_distance summon marker if function grnx:ench/tree/fill/leaf_marker_tag run function grnx:ench/tree/fill/leaf_detect_normal
execute positioned ~ ~ ~-1 if block ~ ~ ~ #minecraft:leaves[persistent=false] unless entity @e[type=marker,tag=grnx.ench.tree.leaf,distance=..0.1] if function grnx:ench/tree/fill/leaf_check_distance summon marker if function grnx:ench/tree/fill/leaf_marker_tag run function grnx:ench/tree/fill/leaf_detect_normal
execute positioned ~ ~1 ~ if block ~ ~ ~ #minecraft:leaves[persistent=false] unless entity @e[type=marker,tag=grnx.ench.tree.leaf,distance=..0.1] if function grnx:ench/tree/fill/leaf_check_distance summon marker if function grnx:ench/tree/fill/leaf_marker_tag run function grnx:ench/tree/fill/leaf_detect_normal
execute positioned ~ ~-1 ~ if block ~ ~ ~ #minecraft:leaves[persistent=false] unless entity @e[type=marker,tag=grnx.ench.tree.leaf,distance=..0.1] if function grnx:ench/tree/fill/leaf_check_distance summon marker if function grnx:ench/tree/fill/leaf_marker_tag run function grnx:ench/tree/fill/leaf_detect_normal
