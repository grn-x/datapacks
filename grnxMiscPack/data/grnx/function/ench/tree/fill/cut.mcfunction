scoreboard players set grnx.ench.tree.damage grnx.const 0
scoreboard players set grnx.ench.tree.valid grnx.const 0
scoreboard players set grnx.ench.tree.sides grnx.const 0
scoreboard players set grnx.ench.tree.pos_x grnx.const 0
scoreboard players set grnx.ench.tree.neg_x grnx.const 0
scoreboard players set grnx.ench.tree.pos_z grnx.const 0
scoreboard players set grnx.ench.tree.neg_z grnx.const 0
scoreboard players set grnx.ench.tree.pos_y grnx.const 0
scoreboard players set grnx.ench.tree.iteration grnx.const 0
scoreboard players set grnx.ench.tree.branch grnx.const 0
$scoreboard players set grnx.ench.tree.stem grnx.const $(t_stem)
$scoreboard players set grnx.ench.tree.nether grnx.const $(t_nether)
$scoreboard players set grnx.ench.tree.max_branch grnx.const $(t_max_branch)
$scoreboard players set grnx.ench.tree.diagonal_up grnx.const $(t_diagonal_up)
$scoreboard players set grnx.ench.tree.diagonal_side grnx.const $(t_diagonal_side)
$data modify storage grnx:storage ench.tree.work.block set value "$(t_block)"
$data modify storage grnx:storage ench.tree.work.animation_block set value "$(t_animation_block)"
$data modify storage grnx:storage ench.tree.work.leaves set value "$(t_leaves)"

# 0 = "no 2x2 corner matched yet"; set to 1/2/3/4 by tag_corner_N if this is a stem
# species, so replant_stem can plant at the exact detected footprint
data modify storage grnx:storage ench.tree.work.corner set value 0

execute if score grnx.ench.tree.stem grnx.const matches 1 run function grnx:ench/tree/log/stem/detect with storage grnx:storage ench.tree.work
function grnx:ench/tree/fill/log_detect_main


# we save the current position into ench.tree.work .pxyz so we can later spawn all evaluated mined lootables to the spot of the originally broken block:

#if we have timber 1 the items fall where they were destroyed, so we save "~" for every macro to evaluate
#if i think about it; every axe should have timber, we need this as a base case, if timber 2 and 3 detection fail so we do this unconditionally, and conditionally overwrite
data modify storage grnx:storage ench.tree.work.px set value "~"
data modify storage grnx:storage ench.tree.work.py set value "~"
data modify storage grnx:storage ench.tree.work.pz set value "~"

#do this via a scoreboard because we want to catch all levels greater than 3 aswell, just in case
execute store result score grnx.ench.tree.enchantment_lvl grnx.const run data get entity @s SelectedItem.components."minecraft:enchantments"."grnx:timber"

#for timber 2 we store the originally destroyed items position
$execute if score grnx.ench.tree.enchantment_lvl grnx.const matches 2 run data modify storage grnx:storage ench.tree.work.px set from entity @n[type=item, nbt={Item:{id:"$(t_namespace):$(t_block)"},Age:0s}] Pos[0]
$execute if score grnx.ench.tree.enchantment_lvl grnx.const matches 2 run data modify storage grnx:storage ench.tree.work.py set from entity @n[type=item, nbt={Item:{id:"$(t_namespace):$(t_block)"},Age:0s}] Pos[1]
$execute if score grnx.ench.tree.enchantment_lvl grnx.const matches 2 run data modify storage grnx:storage ench.tree.work.pz set from entity @n[type=item, nbt={Item:{id:"$(t_namespace):$(t_block)"},Age:0s}] Pos[2]

#for timber 3 we store our own position; timber 3 should not be naturally obtainable, but ill leave this here anyways
execute if score grnx.ench.tree.enchantment_lvl grnx.const matches 3.. run data modify storage grnx:storage ench.tree.work.px set from entity @s Pos[0]
execute if score grnx.ench.tree.enchantment_lvl grnx.const matches 3.. run data modify storage grnx:storage ench.tree.work.py set from entity @s Pos[1]
execute if score grnx.ench.tree.enchantment_lvl grnx.const matches 3.. run data modify storage grnx:storage ench.tree.work.pz set from entity @s Pos[2]

#the gathering enchantment effectively replaces timber 3 
#we check the predicate once then only use the storage flag, this is done here and also in the break function where this flag decides about the pick up delay
data modify storage grnx:storage ench.tree.work.gathering_ench set value 0b
execute as @s if predicate grnx:ench/hand_gathering_ench run data modify storage grnx:storage ench.tree.work.gathering_ench set value 1b

execute as @s if data storage grnx:storage {ench:{tree:{work:{gathering_ench:1b}}}} run data modify storage grnx:storage ench.tree.work.px set from entity @s Pos[0]
execute as @s if data storage grnx:storage {ench:{tree:{work:{gathering_ench:1b}}}} run data modify storage grnx:storage ench.tree.work.py set from entity @s Pos[1]
execute as @s if data storage grnx:storage {ench:{tree:{work:{gathering_ench:1b}}}} run data modify storage grnx:storage ench.tree.work.pz set from entity @s Pos[2]


execute if data storage grnx:storage ench.tree.settings{debug:1b} run tellraw @a ["",{"text":"[tree debug] damage="},{"score":{"name":"grnx.ench.tree.damage","objective":"grnx.const"}},{"text":" sides="},{"score":{"name":"grnx.ench.tree.sides","objective":"grnx.const"}},{"text":" valid="},{"score":{"name":"grnx.ench.tree.valid","objective":"grnx.const"}},{"text":" timber.lvl="},{"score":{"name":"grnx.ench.tree.enchantment_lvl","objective":"grnx.const"}}]


execute as @s unless function grnx:ench/tree/check_durability run return fail

#execute only if the durability is sufficient
execute if score grnx.ench.tree.valid grnx.const matches 1 run function grnx:ench/tree/fill/break
execute if score grnx.ench.tree.valid grnx.const matches 1 run function grnx:ench/tree/replant with storage grnx:storage ench.tree.current


#teleport also the originally mined single log:
$execute as @s if data storage grnx:storage {ench:{tree:{work:{gathering_ench:1b}}}} run data modify entity @n[type=item, nbt={Item:{id:"$(t_namespace):$(t_block)"},Age:0s}] PickupDelay set value 0s
$execute as @s if data storage grnx:storage {ench:{tree:{work:{gathering_ench:1b}}}} run tp @n[type=item, nbt={Item:{id:"$(t_namespace):$(t_block)"},Age:0s}] @s
