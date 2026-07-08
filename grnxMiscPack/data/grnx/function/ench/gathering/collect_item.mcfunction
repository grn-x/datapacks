#called by ench/replant/cut.mcfunction like:
#execute as @s if predicate grnx:ench/hand_gathering_ench positioned as @s as @e[distance=..10,type=item,nbt={Item:{id:"$(c_namespace):$(c_item)"},Age:0s}] 

data modify entity @s PickupDelay set value 0s
tp @s ~ ~ ~


#$tp @e[distance=..10,type=item,nbt={Item:{id:"$(c_namespace):$(c_item)"},Age:0s}] @s
#$tp @e[distance=..10,type=item,nbt={Item:{id:"$(c_namespace):$(c_block)"},Age:0s}] @s
#$execute as @e[distance=..10,type=item,nbt={Item:{id:"$(c_namespace):$(c_item)"},Age:0s}] run data modify entity @s PickupDelay set value 0s
#$execute as @e[distance=..10,type=item,nbt={Item:{id:"$(c_namespace):$(c_block)"},Age:0s}] run data modify entity @s PickupDelay set value 0s
#$tp @e[distance=..10,type=item,nbt={Item:{id:"$(c_namespace):$(c_item)"},Age:0s}] @s
#$tp @e[distance=..10,type=item,nbt={Item:{id:"$(c_namespace):$(c_block)"},Age:0s}] @s
