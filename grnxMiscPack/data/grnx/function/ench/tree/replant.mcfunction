# called from tree/fill/cut once grnx.ench.tree.valid=1 and fill/break has already cleared the tree
# position context here is still the original cut origin


#execute if data entity @s SelectedItem.components."minecraft:enchantments"."grnx:replant" run say has timber
execute as @s unless predicate grnx:ench/mainhand_replant_ench run return run title @s actionbar {"text":"[Timber] Timber pairs with Replant and Gathering!",color:"gray"}


$execute store result score grnx.ench.replant.inventory grnx.const run clear @s minecraft:$(t_sapling) 0

execute if data storage grnx:storage ench.tree.settings{debug:1b} run tellraw @a ["",{"text":"[tree debug] inv.saplings="},{"score":{"name":"grnx.ench.replant.inventory","objective":"grnx.const"}}]


#delegate to respective base if the player has enough saplings
execute if score grnx.ench.tree.stem grnx.const matches 0 if score grnx.ench.replant.inventory grnx.const matches 1.. run function grnx:ench/tree/replant_single with storage grnx:storage ench.tree.current
execute if score grnx.ench.tree.stem grnx.const matches 1 if score grnx.ench.replant.inventory grnx.const matches 4.. run function grnx:ench/tree/replant_stem with storage grnx:storage ench.tree.current
