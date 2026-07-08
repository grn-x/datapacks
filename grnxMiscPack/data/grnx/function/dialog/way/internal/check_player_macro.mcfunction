#macro to check if a user with a given UUID is online/currently exists
data modify storage grnx:storage way.kb.uuid_online_check set value 0b

$execute as @a[nbt={UUID:$(lock_uuid)}] run data modify storage grnx:storage way.kb.uuid_online_check set value 1b
