advancement revoke @s only grnx:interact_interaction



#raycast to find out which entity was clicked, the hit function executes the method block/action as the interaction 
execute if function grnx:dialog/way/check_acquire_lock run data modify storage grnx:storage way.register.raycast_fun_ref set value "grnx:way/block/action"
execute if function grnx:dialog/way/check_acquire_lock run return run execute as @s run function grnx:way/raycast_target/start


#if we land here we werent allowed to interact. regardless the target interaction player uuid gets overwritten in our entity,
#we need to revert this by restoring the back up uuid we save when interaction is allowed. this ensures that later actions always get mapped
#to the right player, not just the last player (also accounting for in our logic non allowed clicks)


data modify storage grnx:storage way.register.raycast_fun_ref set value "grnx:way/block/restore_interaction_target_uuid"
execute as @s at @s run function grnx:way/raycast_target/start