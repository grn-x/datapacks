# to be called as the representing interaction entity to cleanly dismantle a waystone
tag @e remove grnx.waystone.block.interact.temp_selector


#first try removing the data from storage, if this doesnt work, deny the action and quit
#data modify storage grnx:storage way.cmp set value {ref_x:0d, ref_y:0d, ref_z:0d, uuid:{}, callback:"", iter:0d}
#setup the search registers and initiate search

#   excerpt from the setup: we saved the waystone pos from the interaction itself
#       data modify storage grnx:storage way.exchange.w_px set from entity @s Pos[0]
#       data modify storage grnx:storage way.exchange.w_py set from entity @s Pos[1]
#       data modify storage grnx:storage way.exchange.w_pz set from entity @s Pos[2]
#
#       data modify storage grnx:storage way.data append from storage grnx:storage way.exchange

data modify storage grnx:storage way.cmp.ref_x set from entity @s Pos[0]
data modify storage grnx:storage way.cmp.ref_y set from entity @s Pos[1]
data modify storage grnx:storage way.cmp.ref_z set from entity @s Pos[2]

data modify storage grnx:storage way.cmp.uuid set from entity @s UUID


#just noticed that in the second @s selector the tag was missspelt and upon denied block instantiations we were just endlessly removing the last clicked stones index
#this is horrible, as a last kind of safeguard action we initialize the the iter value to something incredibly high
data modify storage grnx:storage way.cmp.iter set value 2147483647


execute unless entity @s[tag=grnx.waystone.block.interact.initialize] unless function grnx:way/block/compare/start run return run tellraw @a [{"text":"[Waystones] Waystone removal failed, the Object at","color":"red", "bold":true, hover_event:{action:show_text,value:"Fatal Error! Consult Server Admin!"}}, {"text":" (", "color":yellow},{"nbt":"way.cmp.ref_x","storage":"grnx:storage", "color":"yellow"},{"text":", ", "color":yellow},{"nbt":"way.cmp.ref_y","storage":"grnx:storage", "color":"yellow"},{"text":", ", "color":yellow},{"nbt":"way.cmp.ref_z","storage":"grnx:storage", "color":"yellow"},{"text":") ", "color":yellow}, {"text":"contains no corresponding data in the Waystone storage! This must be fixed by an admin","color":"red", "bold":true, hover_event:{action:show_text,value:"Fatal Error! Consult Server Admin!"}}]


#say skip deletion TODO
#return run tellraw @a {"storage":"grnx:storage","nbt":"way.cmp"}


#if that didnt fail we now have the iter value inside the way.cmp storage, this is used for the arraymgmt functions where the 
#referenced index is cut out and all following waystone elements have their iter values updated aswell so they are in perfect order

execute unless entity @s[tag=grnx.waystone.block.interact.initialize] run function grnx:way/block/arraymgmt/remove


#if the removal worked, continue with block deconstruction

#execute if entity @s[type=!interaction] run execute as @n[tag=grnx.waystone.block.interact] run return run function grnx:way/block/remove

execute align xyz if block ~ ~ ~ barrier run setblock ~ ~ ~ minecraft:air
execute align xyz if block ~ ~1 ~ barrier run setblock ~ ~1 ~ minecraft:air

#summon minecraft:item ~ ~0.5 ~ {Item:{id:"minecraft:shulker_spawn_egg",count:1,components:{"minecraft:max_stack_size":64,"minecraft:item_model":"grnx:waystone","minecraft:item_name":{"text":"Waystone","italic":false,"color":"aqua"},"minecraft:lore":[{"text":"Right-click to place.","italic":true,"color":"gray"}],"minecraft:custom_data":{"grnx.waystone.block":true},"minecraft:rarity":"rare","minecraft:entity_data":{"id":"minecraft:interaction","Tags":["grnx.waystone.block","grnx.waystone.block.interact"],"width":1.2,"height":2.2,"response":true,"NoGravity":true,"Invulnerable":true}}},PickupDelay:10}

playsound minecraft:block.stone.break block @a ~ ~ ~ 10 0.9
particle minecraft:smoke ~ ~1 ~ 0.3 0.3 0.3 0.02 20

#if being dumb enough to try to set up a waystone directly next to an existing one, this line would clear the display of the existing one, because
#the new one doesnt have one yet, though still executes this function
#kill @n[tag=grnx.waystone.block.display,distance=..2]
function grnx:way/block/remove_matching_itemdisplay_macro with entity @s


#lowering the distance wont work because the display and the interaction somehow are not centered the same???
#theres no entity selected by this line D:
#kill @n[tag=grnx.waystone.block.display,distance=..0.9]


#possibly with just dx and dz? fuck that also doesnt work, ill just summon a dummy armorstand imitating these tags before deletion, how dumb is that
#kill @n[tag=grnx.waystone.block.display,dx=2,dz=2]



#summon minecraft:item ~ ~0.5 ~ {Item:{id:"minecraft:shulker_spawn_egg",count:1,components:{"minecraft:max_stack_size":64,"minecraft:item_model":"grnx:waystone","minecraft:item_name":{"text":"Waystone","italic":false,"color":"aqua"},"minecraft:lore":[{"text":"Right-click to place.","italic":true,"color":"gray"}],"minecraft:custom_data":{"grnx.waystone.block":true},"minecraft:rarity":"rare","minecraft:entity_data":{"id":"minecraft:interaction","Tags":["grnx.waystone.block","grnx.waystone.block.interact","grnx.waystone.block.interact.initialize"],"width":1.2,"height":2.2,"response":true,"NoGravity":true,"Invulnerable":true}}},PickupDelay:10}
summon minecraft:item ~ ~0.5 ~ {Item:{id:"minecraft:shulker_spawn_egg",count:1,components:{"minecraft:max_stack_size":64,"minecraft:item_model":"grnx:waystone","minecraft:item_name":{"text":"Waystone","italic":false,"color":"aqua"},"minecraft:lore":[{"text":"Place to setup; Hitbox 2x1","italic":false,"color":"gray"}],"minecraft:custom_data":{"grnx.waystone.block":true},"minecraft:rarity":"rare","minecraft:entity_data":{"id":"minecraft:interaction","Tags":["grnx.waystone.block","grnx.waystone.block.interact","grnx.waystone.block.interact.initialize"],"data":{"interaction":{"player":{"backup":{}}}},"width":1.2,"height":2.2,"response":true,"NoGravity":true,"Invulnerable":true}}},PickupDelay:10}
kill @s






return fail