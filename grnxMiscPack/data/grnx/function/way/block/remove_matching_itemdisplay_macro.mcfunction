#expects a storage with key UUID like the entity itself. this uuid is compared to the the one saved inside the following path:
#data modify entity @n[type=minecraft:item_display] data.ref_interaction_uuid set from entity @s UUID
#called by remove to remove the matching item display to the interaction entity

$kill @n[tag=grnx.waystone.block.display,distance=..2,nbt={data:{ref_interaction_uuid:$(UUID)}}]
