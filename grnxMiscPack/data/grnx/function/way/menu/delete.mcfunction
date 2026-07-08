execute as @s run say trying to delete

#reset way.exchange
data modify storage grnx:storage way.exchange set value {w_iter:0, w_trigger:250, w_id:0, w_block:"", w_name:"", w_px:0d, w_py:0d, w_pz:0d, w_dimension:"minecraft:overworld"}


#setup the raycast and callback to identify which exact interaction were looking at
data modify storage grnx:storage way.register.raycast_fun_ref set value "grnx:way/block/place_helper_tag_cast"
execute as @s run function grnx:way/raycast_target/start
#the referenced function will add the grnx.waystone.block.interact.temp_selector tag to this mentioned entity

execute if function grnx:dialog/way/check_acquire_lock run function grnx:dialog/way/release_lock


#this function refunds the user by spawning the placed item again while removing the whole waystone

#execute unless function grnx:dialog/way/check_acquire_lock run execute as @n[tag=grnx.waystone.block.interact.initialize,tag=grnx.waystone.block.interact.temp_selector] at @s run return run function grnx:way/block/remove

execute as @n[tag=grnx.waystone.block.interact,tag=grnx.waystone.block.interact.temp_selector] at @s run return run function grnx:way/block/remove



scoreboard players set @s grnx.way.kb.trigger 0
#somehow this already seems to be enough to reset



#TODO test random different waystone getting removed