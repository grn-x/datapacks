# scheduled by the flak raycast hit mcfunction
# takes the next uuid from from the "disabled list" and attempts to remove the tag
# by removing the tag, the main tick function will work on reverting the gliding changes that were performed to disable the eltytra

#TOOD remove; just for testing purposes

#wrap target uuid into a compound usable by a macro:
data modify storage grnx:storage ench.flak.scheduler.lvl1.target set from storage grnx:storage ench.flak.scheduler.lvl1.uuids[0]
data remove storage grnx:storage ench.flak.scheduler.lvl1.uuids[0]

#attempts to remove the tag grnx.ench.flak.disabled from the player with the given uuid
#the success is stored in ench.flak.scheduler.lvl1.success, so we first reset the return register:
data modify storage grnx:storage ench.flak.scheduler.lvl1.success set value 0
function grnx:ench/flak/scheduler/check_online_macro with storage grnx:storage ench.flak.scheduler.lvl1

execute if data storage grnx:storage ench.flak.scheduler.lvl1.success run say player was online; removal positive

execute unless data storage grnx:storage ench.flak.scheduler.lvl1.success run say hold up wait a minute something aint right


tag @a remove grnx.ench.flak.disabled



# if the player isnt online we cant really remove the tag so we append the uuid to another list
# this list is also polled by the tick.mcfunction, if the list isnt empty it will attempt to remove said tag from that uuids player
# see flak scheduler poll offline function 