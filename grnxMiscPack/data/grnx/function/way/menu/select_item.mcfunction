playsound minecraft:block.lever.click master @s




#the integer left in this scoreboard depicts the value clicked:
scoreboard players remove grnx.way.kb.input grnx.const 250


execute store result storage grnx:storage way.teleport.iter int 1 run scoreboard players get grnx.way.kb.input grnx.const


scoreboard players reset @s grnx.way.kb.trigger
#reset scoreboard


#save current location

#set the players current raw position
data modify storage grnx:storage way.teleport.o_x set from entity @s Pos[0]
data modify storage grnx:storage way.teleport.o_y set from entity @s Pos[1]
data modify storage grnx:storage way.teleport.o_z set from entity @s Pos[2]

#set the players rounded current position
execute store result score .temp.toint grnx.const run data get entity @s Pos[0] 1
execute store result storage grnx:storage way.teleport.o_r_x int 1 run scoreboard players get .temp.toint grnx.const

execute store result score .temp.toint grnx.const run data get entity @s Pos[1] 1
execute store result storage grnx:storage way.teleport.o_r_y int 1 run scoreboard players get .temp.toint grnx.const

execute store result score .temp.toint grnx.const run data get entity @s Pos[2] 1
execute store result storage grnx:storage way.teleport.o_r_z int 1 run scoreboard players get .temp.toint grnx.const


#set the players raw target position

#extract the target position from way.data storage and save it into way.teleport
function grnx:way/menu/select_item_macro with storage grnx:storage way.teleport

#notify player about positions in case they want to (manually) revert the teleportation
tellraw @s [{"text":"Attempting to teleport you from your current location: ", "color":green},{"text":"(", "color":gray},{"nbt":"way.teleport.o_r_x","storage":"grnx:storage", "color":"gray"},{"text":", ", "color":gray},{"nbt":"way.teleport.o_r_y","storage":"grnx:storage", "color":"gray"},{"text":", ", "color":gray},{"nbt":"way.teleport.o_r_z","storage":"grnx:storage", "color":"gray"},{"text":") ", "color":gray},{"text":"to the target location at: ", "color":green},{"nbt":"way.teleport.t_name","storage":"grnx:storage", "color":"dark_red"},{"text":" (", "color":gray},{"nbt":"way.teleport.t_x","storage":"grnx:storage", "color":"gray"},{"text":", ", "color":gray},{"nbt":"way.teleport.t_y","storage":"grnx:storage", "color":"gray"},{"text":", ", "color":gray},{"nbt":"way.teleport.t_z","storage":"grnx:storage", "color":"gray"},{"text":") ", "color":gray}]


tag @s add grnx.way.teleporting

# delegate to the teleport pipeline
#first set up the chunk loading, the callback will determine where the programm sequence will continue after force loading the chunks.
data modify storage grnx:storage forceload.exchange set value {px:0d, pz:0d, ptx:0d, ptz:0d, callback:"schedule function grnx:way/teleport/validate_instantiate 2t",waystone:1b, dimension:"minecraft:overworld"}

#explicitly remove because we check for these values to determine wheather to load an area or just a pos
#ptx and ptz are meant for other uses cases where you want to forceload areas specifically
data remove storage grnx:storage forceload.exchange.ptx
data remove storage grnx:storage forceload.exchange.ptz


data modify storage grnx:storage forceload.exchange.px set from storage grnx:storage way.teleport.t_x
data modify storage grnx:storage forceload.exchange.pz set from storage grnx:storage way.teleport.t_z

data modify storage grnx:storage forceload.exchange.dimension set from storage grnx:storage way.teleport.dimension


function grnx:forceload/load