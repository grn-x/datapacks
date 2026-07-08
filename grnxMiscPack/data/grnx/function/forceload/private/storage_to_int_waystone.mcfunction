#forceload doesnt round itself, it only takes ints not doubles, we check ourselves
# we landed here because storage_to_int detected that waystone:1b existed. we therefore can assume that
#the storage only contains two meaningful coordinates from which we can build our small 4x4 area

execute store result score .temp.toint grnx.const run data get storage grnx:storage forceload.exchange.px
scoreboard players add .temp.toint grnx.const 2
execute store result storage grnx:storage forceload.exchange.px int 1 run scoreboard players get .temp.toint grnx.const

execute store result score .temp.toint grnx.const run data get storage grnx:storage forceload.exchange.pz
scoreboard players add .temp.toint grnx.const 2
execute store result storage grnx:storage forceload.exchange.pz int 1 run scoreboard players get .temp.toint grnx.const

#we now assume that the target components are empty, and to be filled with data relative to the single pos passed
execute store result score .temp.toint grnx.const run data get storage grnx:storage forceload.exchange.px
scoreboard players remove .temp.toint grnx.const 4
execute store result storage grnx:storage forceload.exchange.ptx int 1 run scoreboard players get .temp.toint grnx.const

execute store result score .temp.toint grnx.const run data get storage grnx:storage forceload.exchange.pz
scoreboard players remove .temp.toint grnx.const 4
execute store result storage grnx:storage forceload.exchange.ptz int 1 run scoreboard players get .temp.toint grnx.const
