#MUST be called as the player trying to lock
# acquire lock otherwise
data modify storage grnx:storage way.kb.lock set value 1b
data modify storage grnx:storage way.kb.lock_uuid set from entity @s UUID

#important! used in check_lock
return 1
