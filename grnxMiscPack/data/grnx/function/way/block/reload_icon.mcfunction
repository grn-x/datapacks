#to be called as and at the interaction of which we want to reload the icon of
#this function is referenced as a string inside the reload_icon_menu.mcfunction


#partly similar to the code in action.mcfunction 


#identify the corresponding index of the interaction to populate way.exchange being used in the following dialog display

#partly duplicate of the code in remove.mcfunction:


data modify storage grnx:storage way.cmp.ref_x set from entity @s Pos[0]
data modify storage grnx:storage way.cmp.ref_y set from entity @s Pos[1]
data modify storage grnx:storage way.cmp.ref_z set from entity @s Pos[2]

data modify storage grnx:storage way.cmp.uuid set from entity @s UUID

execute unless entity @s[tag=grnx.waystone.block.interact.initialize] unless function grnx:way/block/compare/start run return run tellraw @a [{"text":"[Waystones] Waystone identification failed, the Object at","color":"red", "bold":true, hover_event:{action:show_text,value:"Fatal Error! Consult Server Admin!"}}, {"text":" (", "color":yellow},{"nbt":"way.cmp.ref_x","storage":"grnx:storage", "color":"yellow"},{"text":", ", "color":yellow},{"nbt":"way.cmp.ref_y","storage":"grnx:storage", "color":"yellow"},{"text":", ", "color":yellow},{"nbt":"way.cmp.ref_z","storage":"grnx:storage", "color":"yellow"},{"text":") ", "color":yellow}, {"text":"contains no corresponding data in the Waystone storage! This must be fixed by an admin","color":"red", "bold":true, hover_event:{action:show_text,value:"Fatal Error! Consult Server Admin!"}}]


#say skip deletion TODO
#return run tellraw @a {"storage":"grnx:storage","nbt":"way.cmp"}


#if that didnt fail we now have the iter value inside the way.cmp storage: 
#no we can call /block/get_block similar to as we do in place_finalize.mcfunction
#this will save block id to way.exchange.w_block 

function grnx:way/block/get_block

#now we save the way.exchange.w_block to the way.data[$(iter)].w_block to reload:

function grnx:way/block/reload_icon_macro with storage grnx:storage way.cmp