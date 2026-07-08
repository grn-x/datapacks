# Capture the passing position into storage
# i sadly dont know a better way of doing this other then spawning a temp entity and extracting the pos from that
summon minecraft:marker ~ ~ ~ {Tags:["grnx.way.safespot"]}
data modify storage grnx:storage way.teleport.safe_x set from entity @e[tag=grnx.way.safespot,limit=1] Pos[0]
data modify storage grnx:storage way.teleport.safe_y set from entity @e[tag=grnx.way.safespot,limit=1] Pos[1]
data modify storage grnx:storage way.teleport.safe_z set from entity @e[tag=grnx.way.safespot,limit=1] Pos[2]
scoreboard players set grnx.way.validate.result grnx.const 1
kill @e[tag=grnx.way.safespot]