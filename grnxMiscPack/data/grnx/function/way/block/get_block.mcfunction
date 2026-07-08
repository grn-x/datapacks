#to be execute as and foremost AT the interaction!
summon item_display ~ ~ ~ {Tags:["grnx.waystone.block.blockstate.tempstorage"],Invulnerable:1b}
execute at @s positioned ~ ~-0.9 ~ run loot replace entity @n[tag=grnx.waystone.block.blockstate.tempstorage] contents loot grnx:blockstate/get

data modify storage grnx:storage way.exchange.w_block set from entity @n[tag=grnx.waystone.block.blockstate.tempstorage] item.components.minecraft:custom_data.Name

kill @n[tag=grnx.waystone.block.blockstate.tempstorage]


#check if the block we saved is even allowed:
#tellraw @a {"nbt":"way.exchange.w_block","storage":"grnx:storage"}

#initialize return register:
data remove storage grnx:storage way.item_form.check
#this function will set way.item_form.check to 1b if the list contains this block
function grnx:way/block/no_item_form_check with storage grnx:storage way.exchange

#if the return register was not set, we can return, else we run on
execute unless data storage grnx:storage way.item_form.check run return 1

#cant do that because the target has not been placed yet
#execute as @s at @s on target run tellraw @s 

execute as @s at @s run tellraw @a[distance=..10] [{"text":"[Waystones]", color:"red"},{"text":"For the block you placed the waystone on, exists no corresponding item form. Examples for this include [water, air, powder snow, wall torches, cave vines, crop stems, fire, moving pistons, coral wall fans, wall signs, wall skulls, redstone wire, trip wire etc.]  Because Minecraft's dialogs can't render those, its representation was replaced by a barrier icon!", "color":yellow}]

data modify storage grnx:storage way.exchange.w_block set value "minecraft:barrier"