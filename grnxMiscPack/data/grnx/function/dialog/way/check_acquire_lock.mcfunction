#MUST be called as the entity trying to acquire / check the lock!
#returns 1/true if you can acquire the lock or are the one holding the mutex

#directly pass and succeed if not locked (returns 1)
execute unless data storage grnx:storage {way:{kb:{lock:1b}}} run execute as @s run return run function grnx:dialog/way/internal/acquire_lock

#the aquire function MUST return 1
#the lock boolean technically could be replaced with just the uuid field, first checking if its filled an only then checking the uuid, but this shouldnt matter right now



#if locked check owner:
#compare the uuid inside the lock with the players uuid, if match; pass!

#problem: minecraft doesnt let me use execute if in combination with a macro: 
#https://www.reddit.com/r/MinecraftCommands/comments/1idtxhv/execute_if_function_with_macros/
#why the fuck now i need another value
function grnx:dialog/way/internal/acquired_check_uuid_macro with entity @s
execute if data storage grnx:storage {way:{kb:{lock_uuid_check:1b}}} run return 1


# if all previous executes pass and dont return anything, the lock is ooccupied by a different uuid
# if this player still is on the server / in the world we notify the user
# and fail because the lock really currently is in use
function grnx:dialog/way/internal/check_player_macro with storage grnx:storage way.kb 
execute if data storage grnx:storage {way:{kb:{uuid_online_check:1b}}} run tellraw @s {"text":"The Waystone is currently in use. Try again later.","color":"red"}
execute if data storage grnx:storage {way:{kb:{uuid_online_check:1b}}} run return fail


# if we reached this point all previous executes did not return anything/leave this function
# this means that the lock is occupied but the owner is not on the server anymore. this is bad because we dont know what happened 
# we free the lock anyways return a pass, and notify not only the next user but all players
execute as @s run function grnx:dialog/way/internal/acquire_lock
tellraw @s {"text":"[Waystone] The previous mutex owner disconnected before releasing the lock! This may require action by an admin","color":"yellow"}
return 1