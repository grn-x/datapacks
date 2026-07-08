#executed as the player clicking the button directly 

#{type:"minecraft:item",item:{id:"minecraft:lapis_block"},show_tooltip:1b,width:16,height:16,description:{text:"  Name(-xx, yy, zz)",type:"text",color:"#00ffcc",click_event:{action:"run_command",command:"trigger grnx.way.kb.trigger set 250"},hover_event:{action:"show_text",value:{text:"Click Text to teleport"}}}}

# clear leftover body from any previous run
data remove storage grnx:storage way.listbuilder.body 

scoreboard players set .way.storage.iterator grnx.const 0
execute store result storage grnx:storage way.listbuilder.iterator int 1 run scoreboard players get .way.storage.iterator grnx.const

#set the max to the last iterator value being the biggest index
execute store result score .way.storage.max grnx.const run data get storage grnx:storage way.data[-1].w_iter

function grnx:way/menu/render/list_loop


execute unless data storage grnx:storage way.listbuilder.body run data modify storage grnx:storage way.listbuilder.body append value {type:"minecraft:item",item:{id:"minecraft:lapis_block"},show_tooltip:1b,width:16,height:16,description:{text:"Placeholder (-xx, yy, zz)",type:"text",color:"#00ffcc",click_event:{action:"run_command",command:"trigger grnx.way.kb.trigger set 250"},hover_event:{action:"show_text",value:{text:"Click Text to teleport"}}}}

execute as @s at @s run function grnx:way/menu/render/list_render_macro with storage grnx:storage way.listbuilder 

execute unless score .way.storage.dialog.success grnx.const matches 1 run tellraw @a {"text":"[Waystones] Dialog rendering failed. A Waystone references a block whose block ID does not have a matching item ID. Examples for this include [water, air, powder snow, wall torches, cave vines, crop stems, fire, moving pistons, coral wall fans, wall signs, wall skulls, redstone wire, trip wire etc. (in 21.11 153 blocks that I in fact actually tried to already filter out)] Minecraft dialogs can only display item IDs, causing the dialog to silently fail. Please try to find the Waystone standing on such a block and move it elsewhere!","color":"red", "bold":true, hover_event:{action:show_text,value:"Fatal Error! Remove the last placed waystones until it works again"}}

