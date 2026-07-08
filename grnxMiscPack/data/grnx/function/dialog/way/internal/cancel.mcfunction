#revoke scoreboard trigger rights
scoreboard players reset @s grnx.way.kb.trigger

#reset input buffer and clear lock
function grnx:dialog/way/release_lock
#data modify storage grnx:storage way.kb set value {current:[],display:"",join_work:[],join_head:"", lock:0b}

#hook for whatever should happen if user cancels; in my case the waystone gets destroyed



#in my case delete the initial spawn creation and refund the user the placed block/entity
#essentially the same as in place.mcfunction and the json recipe
#where we also do this if the setup process fails not because the user cancels(like here) but because the interface is occupied and the user is denied access
execute as @n[type=interaction, tag=grnx.waystone.block.interact.initialize] at @s run function grnx:way/block/remove
 #execute as @n[tag=grnx.waystone.block.interact.initialize] run return run function grnx:way/block/remove
