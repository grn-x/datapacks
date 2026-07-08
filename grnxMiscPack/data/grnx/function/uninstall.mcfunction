scoreboard objectives remove grnx.raycast.raycast
scoreboard objectives remove grnx.raycast.useStick

scoreboard objectives remove grnx.ench.tree.mined.oak
scoreboard objectives remove grnx.ench.tree.mined.birch
scoreboard objectives remove grnx.ench.tree.mined.spruce
scoreboard objectives remove grnx.ench.tree.mined.jungle
scoreboard objectives remove grnx.ench.tree.mined.pale_oak
scoreboard objectives remove grnx.ench.tree.mined.dark_oak
scoreboard objectives remove grnx.ench.tree.mined.mangrove
scoreboard objectives remove grnx.ench.tree.mined.cherry
scoreboard objectives remove grnx.ench.tree.mined.acacia
scoreboard objectives remove grnx.ench.tree.mined.warped
scoreboard objectives remove grnx.ench.tree.mined.crimson

scoreboard objectives remove grnx.const

data remove storage grnx:storage ench
data remove storage grnx:storage ench_meta
data remove storage grnx:storage ench_current
data remove storage grnx:storage ench_work

kill @e[type=marker, tag=grnx.log]
kill @e[type=marker, tag=grnx.leaf]

say grnxMiscPack uninstalled
#todo