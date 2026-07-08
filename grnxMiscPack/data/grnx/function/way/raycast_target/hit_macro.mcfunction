#expects a storage (way.register) to be passed containing a string with a function reference raycast_fun_ref 
#which can be configured before to execute different callbacks
#execute as @n[tag=grnx.waystone.block.interact] at @s run function grnx:way/block/action
#execute as @n[tag=grnx.waystone.block.interact] at @s run function grnx:way/block/action


$execute as @n[tag=grnx.waystone.block.interact] at @s run function $(raycast_fun_ref)
