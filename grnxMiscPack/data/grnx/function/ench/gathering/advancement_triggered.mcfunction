advancement revoke @s only grnx:gathering_ench_player_killed_entity
#TODO extend for bow, crossbow and trident kills aswell, this would be cool as hell
tag @s add grnx.ench.gath.schedule

## if we find a new item nearby we:
#execute as @s if predicate grnx:ench/hand_gathering_ench positioned as @s as @e[distance=..10,type=item,nbt={Item:{id:"$(c_namespace):$(c_item)"},Age:0s}] run function grnx:ench/gathering/collect_item
execute if entity @e[type=item,nbt={Age:0s},distance=..10] \
    positioned as @s as @e[distance=..10,type=item,nbt={Age:0s}] \
    run function grnx:ench/gathering/collect_item

execute if entity @e[type=item,nbt={Age:0s},distance=..10] \
    run tag @s remove grnx.ench.gath.schedule

execute unless entity @e[type=item,nbt={Age:0s},distance=..10] \ 
    run schedule function grnx:ench/gathering/scheduled_pickup 1t
#schedule function grnx:ench/gathering/collect_item_check 1t