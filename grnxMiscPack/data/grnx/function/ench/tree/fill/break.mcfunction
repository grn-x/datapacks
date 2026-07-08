execute if data storage grnx:storage ench.tree.settings{break_leaves:1b} as @e[type=marker,tag=grnx.ench.tree.log] at @s if score grnx.ench.tree.nether grnx.const matches 0 run function grnx:ench/tree/fill/leaf_detect_normal
execute if data storage grnx:storage ench.tree.settings{break_leaves:1b} as @e[type=marker,tag=grnx.ench.tree.log] at @s if score grnx.ench.tree.nether grnx.const matches 1 run function grnx:ench/tree/fill/leaf_detect_nether

#TODO: Testing only, writing player pos into ench.tree.work so that all the mined items can be conveniently placed at the players pos:
#data modify storage grnx:storage ench.tree.work.px set from entity @p[tag=grnx.ench.tree.actor] Pos[0]
#data modify storage grnx:storage ench.tree.work.py set from entity @p[tag=grnx.ench.tree.actor] Pos[1]
#data modify storage grnx:storage ench.tree.work.pz set from entity @p[tag=grnx.ench.tree.actor] Pos[2]
#these fields are now already being populated in preceeding locate_drop_macro calls
#ultimately we want the lootables to spawn at the mined block not the player!

execute at @e[type=marker,tag=grnx.ench.tree.log] run function grnx:ench/tree/fill/log_break with storage grnx:storage ench.tree.work
execute at @e[type=marker,tag=grnx.ench.tree.leaf] run function grnx:ench/tree/fill/leaf_break with storage grnx:storage ench.tree.work
kill @e[type=marker,tag=grnx.ench.tree.log]
kill @e[type=marker,tag=grnx.ench.tree.leaf]
