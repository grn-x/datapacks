# gets executed as and at the interaction, gets called by the function that hooks the advancement trigger (place function)

execute align xyz run setblock ~ ~ ~ minecraft:barrier
execute align xyz run setblock ~ ~1 ~ minecraft:barrier

execute align xyz run summon minecraft:item_display ~ ~1 ~ {Tags:["grnx.waystone.block","grnx.waystone.block.display", "grnx.waystone.block.display.initialize"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.5f,0.0f,0.5f],scale:[1.0f,2.0f,1.0f]},item:{id:"minecraft:shulker_spawn_egg",components:{"minecraft:item_model":"grnx:waystone","minecraft:custom_data":{"grnx.waystone.block":true}}},item_display:"fixed",brightness:{block:15,sky:15},shadow_radius:0.5f,NoGravity:1b,Invulnerable:1b,data:{ref_interaction_uuid:{}}}

#store the interactions uuid inside the item display for later matching 
data modify entity @n[type=minecraft:item_display, tag=grnx.waystone.block.display.initialize] data.ref_interaction_uuid set from entity @s UUID
tag @n[type=minecraft:item_display, tag=grnx.waystone.block.display.initialize] remove grnx.waystone.block.display.initialize
playsound minecraft:block.stone.place block @a ~ ~ ~ 10 0.8
particle minecraft:soul_fire_flame ~ ~1 ~ 0.3 0.5 0.3 0.05 20
