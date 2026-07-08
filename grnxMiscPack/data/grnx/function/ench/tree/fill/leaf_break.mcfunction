# expects macro input like ench.tree.work for the `leaves` key as well as for the coordinates of where to spawn the lootable evaluation
# this could be the players position, the position of the mined block as well as the blocks position itself if we set them to '~'

execute if data storage grnx:storage ench.tree.settings{leaf_animation:1b} run function grnx:ench/tree/fill/leaf_animate with storage grnx:storage ench.tree.work


#execute positioned ~ ~ ~ as @a[tag=grnx.ench.tree.actor,limit=1] run loot spawn ~ ~ ~ mine ~ ~ ~ mainhand
#TODO Testing; see the call in break.mcfunction!
$execute positioned ~ ~ ~ as @a[tag=grnx.ench.tree.actor,limit=1] run loot spawn $(px) $(py) $(pz) mine ~ ~ ~ mainhand
$execute if data storage grnx:storage {ench:{tree:{work:{gathering_ench:1b}}}} positioned $(px) $(py) $(pz) as @e[type=item,distance=..0.6] run data modify entity @s PickupDelay set value 0s

#even for the gathering ench we can do loot give directly because it wouid fail for full inventories

setblock ~ ~ ~ air
$particle minecraft:block{block_state:"minecraft:$(leaves)"} ~ ~ ~ 0.5 0.5 0.5 1 5
