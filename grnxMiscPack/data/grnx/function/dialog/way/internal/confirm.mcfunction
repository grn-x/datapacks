execute unless data storage grnx:storage way.kb.current[0] run return run function grnx:dialog/way/internal/cancel

#copy data from the 'session limited' data to the persistent exchange buffer
data modify storage grnx:storage way.exchange.w_name set from storage grnx:storage way.kb.display


# Disable trigger and release lock first
#reset all other fields and clear clear lock
function grnx:dialog/way/release_lock
#data modify storage grnx:storage way.kb set value {current:[],display:"",join_work:[],join_head:"",lock:0b}

#reject empty names TODO implement working edgecase!
#execute unless data storage grnx:storage way.kb.current[0] run return 0 #return fail? TODO

# Build final flat string into way.kb.display
function grnx:dialog/way/internal/join_start


#call my hook:

#setup the raycast and callback to identify which exact interaction were looking at
data modify storage grnx:storage way.register.raycast_fun_ref set value "grnx:way/block/place_helper_tag_cast"
execute as @s run function grnx:way/raycast_target/start
#the referenced function will add the grnx.waystone.block.interact.temp_selector tag to this mentioned entity

execute as @n[type=interaction, tag=grnx.waystone.block.interact.initialize,tag=grnx.waystone.block.interact.temp_selector] at @s run function grnx:way/block/place_finalize
#we remove this special tag from the entity inside the place_finalize method (what a fucking chaos)