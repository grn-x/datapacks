execute as @s run say trying to reload icon
#called by the process.mcfunction switch inside the dialog

#release the lock if we already have it because we exit afterwards
#should always be the case since only through acquiring the lock we were able to open the previous dialog

execute unless function grnx:dialog/way/check_acquire_lock run return fail
function grnx:dialog/way/release_lock


#setup the raycast and callback to identify which exact interaction were looking at
data modify storage grnx:storage way.register.raycast_fun_ref set value "grnx:way/block/reload_icon"
execute as @s run function grnx:way/raycast_target/start

#the referenced function will be called as and at the interaction were looking at. continue there


#from the delete.mcfunction: 
#TODO test random different waystone getting removed