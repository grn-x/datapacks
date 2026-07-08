#to be execute as and at the interaction:
execute unless entity @s[type=interaction,tag=grnx.waystone.block.interact.initialize] run say place_finalize.mcfunction called by the wrong entity!
#execute unless entity @s[type=interaction,tag=grnx.waystone.block.interact.initialize] run return run function grnx:way/block/place_finalize #would this just loop overflow?
execute unless entity @s[type=interaction,tag=grnx.waystone.block.interact.initialize] run return fail



#TODO!!
data modify entity @n[type=interaction,tag=grnx.waystone.block.interact.initialize] CustomName set from storage grnx:storage way.exchange.w_name
#data modify entity @n[type=item_display,tag=grnx.waystone.block.display.initialize] CustomName set from storage grnx:storage way.exchange.w_name

tag @n[type=interaction,tag=grnx.waystone.block.interact.initialize] remove grnx.waystone.block.interact.initialize
#tag @n[type=item_display,tag=grnx.waystone.block.display.initialize] remove grnx.waystone.block.display.initialize

tag @s remove grnx.waystone.block.interact.temp_selector

#todo
#load coordinates into the coordinate storage
#reference from load: data modify storage grnx:storage way.exchange set value {w_iter:0d,w_id:0d, w_name:"", w_px:0d, w_py:0d, w_pz:0d}


#retrieve last index, if first element use -1 and then increment by one for next element
execute if data storage grnx:storage way.data[-1] store result score .way.storage.iterator grnx.const run data get storage grnx:storage way.data[-1].w_iter
execute unless data storage grnx:storage way.data[-1] run scoreboard players set .way.storage.iterator grnx.const -1 

scoreboard players add .way.storage.iterator grnx.const 1

#save index to way.exchange.w_iter
execute store result storage grnx:storage way.exchange.w_iter int 1.0 run scoreboard players get .way.storage.iterator grnx.const


#increment scoreboard by 250 
scoreboard players add .way.storage.iterator grnx.const 250
#save this number as trigger value for the tp command
execute store result storage grnx:storage way.exchange.w_trigger int 1.0 run scoreboard players get .way.storage.iterator grnx.const



#save block id to way.exchange.w_block 
function grnx:way/block/get_block


data modify storage grnx:storage way.exchange.w_px set from entity @s Pos[0]
data modify storage grnx:storage way.exchange.w_py set from entity @s Pos[1]
data modify storage grnx:storage way.exchange.w_pz set from entity @s Pos[2]

data modify storage grnx:storage way.exchange.w_id set from entity @s UUID


data modify storage grnx:storage way.data append from storage grnx:storage way.exchange



#unlimited backup, keeps track of every item regardless of removes or renames
data modify storage grnx:storage way.data_backup append from storage grnx:storage way.exchange


#tellraw @a {"storage":"grnx:storage","nbt":"way.exchange"}
#say placeholder: 
#tellraw @a {"storage":"grnx:storage","nbt":"way.data"}
