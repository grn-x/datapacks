execute if score grnx.ench.tree.valid grnx.const matches 1 run return 1
execute if score grnx.ench.tree.nether grnx.const matches 0 run execute if block ~1 ~ ~ #minecraft:leaves[persistent=false] run scoreboard players set grnx.ench.tree.pos_x grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 0 run execute if block ~-1 ~ ~ #minecraft:leaves[persistent=false] run scoreboard players set grnx.ench.tree.neg_x grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 0 run execute if block ~ ~ ~1 #minecraft:leaves[persistent=false] run scoreboard players set grnx.ench.tree.pos_z grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 0 run execute if block ~ ~ ~-1 #minecraft:leaves[persistent=false] run scoreboard players set grnx.ench.tree.neg_z grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 0 run execute if block ~ ~1 ~ #minecraft:leaves[persistent=false] run scoreboard players set grnx.ench.tree.pos_y grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 1 run execute if block ~1 ~ ~ #grnx:nether_leaves run return run scoreboard players set grnx.ench.tree.valid grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 1 run execute if block ~-1 ~ ~ #grnx:nether_leaves run return run scoreboard players set grnx.ench.tree.valid grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 1 run execute if block ~ ~ ~1 #grnx:nether_leaves run return run scoreboard players set grnx.ench.tree.valid grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 1 run execute if block ~ ~ ~-1 #grnx:nether_leaves run return run scoreboard players set grnx.ench.tree.valid grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 1 run execute if block ~ ~1 ~ #grnx:nether_leaves run return run scoreboard players set grnx.ench.tree.valid grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 1 run execute if block ~ ~-1 ~ #grnx:nether_leaves run return run scoreboard players set grnx.ench.tree.valid grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 1 run execute if block ~1 ~ ~1 #grnx:nether_leaves run return run scoreboard players set grnx.ench.tree.valid grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 1 run execute if block ~-1 ~ ~1 #grnx:nether_leaves run return run scoreboard players set grnx.ench.tree.valid grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 1 run execute if block ~1 ~ ~-1 #grnx:nether_leaves run return run scoreboard players set grnx.ench.tree.valid grnx.const 1
execute if score grnx.ench.tree.nether grnx.const matches 1 run execute if block ~-1 ~ ~-1 #grnx:nether_leaves run return run scoreboard players set grnx.ench.tree.valid grnx.const 1
execute if score grnx.ench.tree.pos_x grnx.const matches 1 run scoreboard players add grnx.ench.tree.sides grnx.const 1
execute if score grnx.ench.tree.neg_x grnx.const matches 1 run scoreboard players add grnx.ench.tree.sides grnx.const 1
execute if score grnx.ench.tree.pos_z grnx.const matches 1 run scoreboard players add grnx.ench.tree.sides grnx.const 1
execute if score grnx.ench.tree.neg_z grnx.const matches 1 run scoreboard players add grnx.ench.tree.sides grnx.const 1
execute if score grnx.ench.tree.pos_y grnx.const matches 1 run scoreboard players add grnx.ench.tree.sides grnx.const 1
execute if score grnx.ench.tree.sides grnx.const matches 4.. run scoreboard players set grnx.ench.tree.valid grnx.const 1
