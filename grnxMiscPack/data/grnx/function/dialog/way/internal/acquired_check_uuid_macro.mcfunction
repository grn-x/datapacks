#expects the players nbt datastructure to be passed in order to extract the UUID and compare it to the lock!

#first reset the return value register:
data modify storage grnx:storage way.kb.lock_uuid_check set value 0b

$execute if data storage grnx:storage {way:{kb:{lock_uuid:$(UUID)}}} run data modify storage grnx:storage way.kb.lock_uuid_check set value 1b

#if the uuid from the passed player is different from the one stored in the storage return a fail
# the return value cant actually be fucking read because macros dont work with executes so we save the fail in the storage
#data modify storage grnx:storage way.kb.lock_uuid_check set value 0b
