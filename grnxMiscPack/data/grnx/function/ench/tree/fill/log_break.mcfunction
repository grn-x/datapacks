execute if data storage grnx:storage ench.tree.settings{log_animation:1b} run function grnx:ench/tree/fill/log_animate with storage grnx:storage ench.tree.work


#setblock ~ ~ ~ air destroy
#the loot command is technically not needed here, but it does matter where the loot is placed
$execute positioned ~ ~ ~ as @a[tag=grnx.ench.tree.actor,limit=1] run loot spawn $(px) $(py) $(pz) mine ~ ~ ~ mainhand
$execute if data storage grnx:storage {ench:{tree:{work:{gathering_ench:1b}}}} positioned $(px) $(py) $(pz) as @e[type=item,distance=..0.6] run data modify entity @s PickupDelay set value 0s
setblock ~ ~ ~ air