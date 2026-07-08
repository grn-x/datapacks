scoreboard players set @s grnx.ench.tree.mined.oak 0
scoreboard players set @s grnx.ench.tree.mined.birch 0
scoreboard players set @s grnx.ench.tree.mined.spruce 0
scoreboard players set @s grnx.ench.tree.mined.jungle 0
scoreboard players set @s grnx.ench.tree.mined.pale_oak 0
scoreboard players set @s grnx.ench.tree.mined.dark_oak 0
scoreboard players set @s grnx.ench.tree.mined.mangrove 0
scoreboard players set @s grnx.ench.tree.mined.cherry 0
scoreboard players set @s grnx.ench.tree.mined.acacia 0

scoreboard players set @s grnx.ench.tree.mined.warped 0
scoreboard players set @s grnx.ench.tree.mined.crimson 0

tag @s remove grnx.ench.tree.actor

#TODO
#reset @s all scores 
#kill all markers 
#reset t_iterator t_type


# tree/end_algo.mcfunction



# marker cleanup, if the mining succeeded, these wont do anything, but in the case that mining the tree was denied because the durability was too low we have to clean up
kill @e[type=marker,tag=grnx.ench.tree.log]
kill @e[type=marker,tag=grnx.ench.tree.leaf]



# reset some crucial counters, should also be redundant because cut.mcfunction will always reset/ re-zero itself on a new run
scoreboard players set grnx.ench.tree.damage grnx.const 0
scoreboard players set grnx.ench.tree.valid grnx.const 0
scoreboard players set grnx.ench.tree.sides grnx.const 0
scoreboard players set grnx.ench.tree.iteration grnx.const 0
scoreboard players set grnx.ench.tree.branch grnx.const 0