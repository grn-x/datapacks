# BFS distance; only follow a neighbour leaf if its distance blockstate is exactly 1 greater than the current marker's stored score (@s grnx.const)
# we exploit minecrafts auto-maintained 'distance' blockstate as a free pre-computed BFS distance field :D
execute if block ~ ~ ~ #minecraft:leaves[distance=1] if score @s grnx.const matches 0 run return 1
execute if block ~ ~ ~ #minecraft:leaves[distance=2] if score @s grnx.const matches 1 run return 1
execute if block ~ ~ ~ #minecraft:leaves[distance=3] if score @s grnx.const matches 2 run return 1
execute if block ~ ~ ~ #minecraft:leaves[distance=4] if score @s grnx.const matches 3 run return 1
execute if block ~ ~ ~ #minecraft:leaves[distance=5] if score @s grnx.const matches 4 run return 1
execute if block ~ ~ ~ #minecraft:leaves[distance=6] if score @s grnx.const matches 5 run return 1
execute if block ~ ~ ~ #minecraft:leaves[distance=7] if score @s grnx.const matches 6 run return 1
