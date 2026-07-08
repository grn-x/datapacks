#advancement trigger hook, called as the player who used the spawnegg
advancement revoke @s only grnx:waystone_place
advancement revoke @s only grnx:interact_interaction


#now after 


#if the gui is locked that also means that one waystone is currently being setup
#kill the initial 
#refund the user by spawning this item 
#exit as fail

playsound minecraft:block.stone.place

#setup the raycast and callback to identify which exact interaction were looking at
data modify storage grnx:storage way.register.raycast_fun_ref set value "grnx:way/block/place_helper_tag_cast"
execute if function grnx:dialog/way/check_acquire_lock as @s run function grnx:way/raycast_target/start
#the referenced function will add the grnx.waystone.block.interact.temp_selector tag to this mentioned entity


#this function refunds the user by spawning the placed item again and removing the initially created (spawnegg) interaction 

#we fucking need to summon a dummy display to sacrifice to the remove function, because else you could have the edge case of deleting a different waystones display; see the spawn function for what were doing
#execute unless function grnx:dialog/way/check_acquire_lock run execute as @n[tag=grnx.waystone.block.interact.initialize,tag=grnx.waystone.block.interact.temp_selector] at @s align xyz run summon armor_stand ~ ~1 ~ {Invulnerable:1b,Invisible:1b,Tags:["grnx.waystone.block","grnx.waystone.block.display","rnx.waystone.block.display.initialize"]}

execute unless function grnx:dialog/way/check_acquire_lock run execute as @n[tag=grnx.waystone.block.interact.initialize,tag=grnx.waystone.block.interact.temp_selector] at @s run return run function grnx:way/block/remove
#this function also directly returns, we dont get the chance to remove this special temporary selector but we also dont need to because the interaction doesnt exist afterwards

execute as @n[tag=grnx.waystone.block.interact.initialize,tag=grnx.waystone.block.interact.temp_selector] at @s unless block ~ ~ ~ air run return run function grnx:way/block/remove
execute as @n[tag=grnx.waystone.block.interact.initialize,tag=grnx.waystone.block.interact.temp_selector] at @s unless block ~ ~1 ~ air run return run function grnx:way/block/remove



execute as @n[tag=grnx.waystone.block.interact.initialize, tag=grnx.waystone.block.interact.temp_selector] at @s run function grnx:way/block/spawn


data modify storage grnx:storage way.exchange.w_dimension set from entity @s Dimension

#dialog show @s grnx:way/setup
execute as @s run function grnx:dialog/way/open

#because the dialog is non-blocking and the code execution continues instead of pausing until the dialog was closed
#we put all following code pieces into the place_finalize function being called by confirm after finishing the input 


execute as @n[tag=grnx.waystone.block.interact.initialize, tag=grnx.waystone.block.interact.temp_selector] at @s run tag @s remove grnx.waystone.block.interact.temp_selector
