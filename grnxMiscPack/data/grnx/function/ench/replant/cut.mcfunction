#called by locate_drop_macro.mcfuction as the player and at the crop spawn

#clear the player of his seed regardless if already picked up or not, the player just needs to have some buffer capacity in their inventory
# if clearing was successful we plant a crop at this position / the farmland below, this needs some testing

#i just noticed we really do first need to check if theres farmland below, when mining regular grass on a grassblock it also triggers, not exactly what we want so if theres no farmland we exit
say cut triggered

$execute if block ~ ~-1 ~ minecraft:$(c_soil) run function grnx:ench/repl/replant/place with storage grnx:storage ench.repl.current



#instantly deactivate all other seeds that were spawned in the same tick nearby; avoid race conditions and wrong taggings in the next mine wave
$tag @e[distance=..10,type=item,nbt={Item:{id:"$(c_namespace):$(c_item)"},Age:0s}] add grnx.ench.repl.claimed

#if the gathering predicate matches we execute positioned as the 'actor' mining the crops, but execute AS all the newly spawned crops and produce;
# inside the collect item function we modify the pickup delay and teleport to relative position which is the actor
$execute as @s if predicate grnx:ench/hand_gathering_ench positioned as @s as @e[distance=..10,type=item,nbt={Item:{id:"$(c_namespace):$(c_item)"},Age:0s}] run function grnx:ench/gathering/collect_item
$execute as @s if predicate grnx:ench/hand_gathering_ench positioned as @s as @e[distance=..10,type=item,nbt={Item:{id:"$(c_namespace):$(c_produce)"},Age:0s}] run function grnx:ench/gathering/collect_item



$execute unless block ~ ~-1 ~ $(c_namespace):$(c_soil) run return fail

# try to consume one seed item from the player who mined it, if successful we can replant
$execute store success score grnx.ench.repl.consumed grnx.const run clear @s $(c_namespace):$(c_item) 1



#execute if score grnx.ench.repl.consumed grnx.const matches 1 run function grnx:ench/replant/roll_stage with storage grnx:storage ench.repl.current
$execute if score grnx.ench.repl.consumed grnx.const matches 1 unless function grnx:ench/replant/roll_stage run return run setblock ~ ~ ~ $(c_namespace):$(c_block)[age=0]

#$execute if score grnx.ench.repl.consumed grnx.const matches 1 run setblock ~ ~ ~ $(c_namespace):$(c_block)[age=0]

