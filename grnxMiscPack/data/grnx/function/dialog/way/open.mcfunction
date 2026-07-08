#must be executed as the player to run this dialog on; idk why this should ever be not the case, but ensure this anyways

# reset the input buffer
#data modify storage grnx:storage way.kb set value {current:[],display:"",join_work:[],join_head:"", lock:0b, lock_uuid:[], lock_uuid_check:0b}

data modify storage grnx:storage way.kb.current set value []
data modify storage grnx:storage way.kb.display set value ""
data modify storage grnx:storage way.kb.join_work set value []
data modify storage grnx:storage way.kb.join_head set value ""


execute as @s[type=!player] run tellraw @a {"text":"[Waystones] Something went horribly wrong, search for this error message in the code and figure out how this couldve happened :O","color":"red"}
execute as @s[type=!player] run return fail

execute unless function grnx:dialog/way/check_acquire_lock run return fail


# enable the scoreboard triggers for this player (will get disabled afterwards again)
scoreboard players enable @s grnx.way.kb.trigger

# show the initial dialog
function grnx:dialog/way/internal/render with storage grnx:storage way.kb
