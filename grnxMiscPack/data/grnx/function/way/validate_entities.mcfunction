#gets called on every reload, optionally also manually
#checks if for all in storage provided waystones their interaction and display entity still exists and wasnt accidentally killed by /kill or something 
#afterwards also check the barriers, though this is less important
#say checking interaction entites...

#summon interaction ~ ~ ~ {width:1f,height:2f,response:0b,Tags:["grnx.way.interaction"]}


# grnx:way/validate_entities
#execute as @e[tag=grnx.waystone.block.interact] at @s align xyz run setblock ~ ~ ~ minecraft:barrier
#execute as @e[tag=grnx.waystone.block.interact] at @s align xyz run setblock ~ ~1 ~ minecraft:barrier
#TODO

advancement revoke @a only grnx:waystone_place
advancement revoke @a only grnx:interact_interaction
