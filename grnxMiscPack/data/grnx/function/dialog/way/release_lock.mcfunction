#must be called as the player checking the lock
# fail if already locked
execute unless data storage grnx:storage {way:{kb:{lock:1b}}} run tellraw @s {"text":"The Waystone wasnt locked previously","color":"red"}
execute unless data storage grnx:storage {way:{kb:{lock:1b}}} run return fail

#check if self is lock owner
function grnx:dialog/way/internal/acquired_check_uuid_macro with entity @s
#macroed functions dont work with returns so check registers:

#if the register is not set to true, it was locked by different uuid
execute unless data storage grnx:storage {way:{kb:{lock_uuid_check:1b}}} run tellraw @s {"text":"The Waystone is locked by a different player. You cant release it!","color":"red"}
execute unless data storage grnx:storage {way:{kb:{lock_uuid_check:1b}}} run return fail


#if all executes previously passed without running a return, it means that we are the owner
#we reset the lock storage and return a pass

# release lock otherwise
data modify storage grnx:storage way.kb.lock set value 0b
#remove not set 0 to maybe use this in later versions instead of the redundant lock boolean
#data remove storage grnx:storage way.kb.lock_uuid
data modify storage grnx:storage way.kb.lock_uuid set value []
data modify storage grnx:storage way.kb.lock_uuid_check set value 0b


data modify storage grnx:storage way.kb set value {current:[],display:"",join_work:[],join_head:"",lock:0b,lock_uuid:[],lock_uuid_check:0b}
scoreboard players reset @s grnx.way.kb.trigger

return 1