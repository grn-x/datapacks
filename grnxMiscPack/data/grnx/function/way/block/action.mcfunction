# Runs as the interaction entity, at its position
# only runs if weve confirmed that opening the dialog is permitted
# copy current player target id to backup location just in case another entity tried to use the waystone in the meantime and skewed this nbt

data modify entity @s data.interaction.player.backup set from entity @s interaction.player
#if we were to execute from the player but we arent
#data modify entity @n[type=minecraft:interaction] data.interaction.player.backup set from entity @s UUID

playsound minecraft:block.amethyst_block.chime block @a ~ ~ ~ 10 1.2
particle minecraft:end_rod ~ ~1 ~ 0.2 0.5 0.2 0.02 150



#reset the exchange storage
data modify storage grnx:storage way.exchange set value {w_iter:0, w_trigger:250, w_id:0, w_block:"", w_name:"", w_px:0d, w_py:0d, w_pz:0d, w_dimension:"minecraft:overworld"}



#identify the corresponding index of the interaction to populate way.exchange being used in the following dialog display

#partly duplicate of the code in remove.mcfunction:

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

execute unless entity @s[tag=grnx.waystone.block.interact.initialize] unless function grnx:way/block/compare/start run return run tellraw @a [{"text":"[Waystones] Waystone identification failed, the Object at","color":"red", "bold":true, hover_event:{action:show_text,value:"Fatal Error! Consult Server Admin!"}}, {"text":" (", "color":yellow},{"nbt":"way.cmp.ref_x","storage":"grnx:storage", "color":"yellow"},{"text":", ", "color":yellow},{"nbt":"way.cmp.ref_y","storage":"grnx:storage", "color":"yellow"},{"text":", ", "color":yellow},{"nbt":"way.cmp.ref_z","storage":"grnx:storage", "color":"yellow"},{"text":") ", "color":yellow}, {"text":"contains no corresponding data in the Waystone storage! This must be fixed by an admin","color":"red", "bold":true, hover_event:{action:show_text,value:"Fatal Error! Consult Server Admin!"}}]


#say skip deletion TODO
#return run tellraw @a {"storage":"grnx:storage","nbt":"way.cmp"}


#if that didnt fail we now have the iter value inside the way.cmp storage: 
#we index data at way.cmp.iter and copy that to way.exchange for the later code to use


execute as @s on target run return run function grnx:way/open_menu_delegate_macro with storage grnx:storage way.cmp

#the storage here is passed for purely symbolic purposes, in reality the storage is only used in a latter function call and useless here
#but we do it to signal its use explicitly 


#we need to lock the waystones here aswell!!  #TODO?





#retrieve player by the uuid inside the interaction (@s) and provide callback function by modifying tag 
#data modify storage grnx:storage way.register.func set value ":way/open_menu"
#data modify storage grnx:storage way.register.UUID set from entity @s interaction.player
#function grnx:way/selector/eval_player_func_macro with storage grnx:storage way.register
