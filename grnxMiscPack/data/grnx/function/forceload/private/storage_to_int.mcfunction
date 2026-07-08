#forceload doesnt round itself, it only takes ints not doubles, we check ourselves


#if the custom waystone:1b exists AND ptx and ptz are not set (we dont want to overwrite either the a manual setup of those two, or for example when calling this function a second time for removal, the setup values that were calculated during load already) we add +2 and -2 to every component accordingly, to enlargen the forceloaded chunks if the waystone happens to be on a chunkborder
#we prematurely exit, but essentially do the same with the exception of doing some simple arithmetics to build this area around the single pos passed:
execute if data storage grnx:storage forceload.exchange.waystone unless data storage grnx:storage forceload.exchange.ptx unless data storage grnx:storage forceload.exchange.ptz run return run function grnx:forceload/private/storage_to_int_waystone

execute store result score .temp.toint grnx.const run data get storage grnx:storage forceload.exchange.px
execute store result storage grnx:storage forceload.exchange.px int 1 run scoreboard players get .temp.toint grnx.const

execute store result score .temp.toint grnx.const run data get storage grnx:storage forceload.exchange.pz
execute store result storage grnx:storage forceload.exchange.pz int 1 run scoreboard players get .temp.toint grnx.const


#if ptx and ptz both exist do the same
execute if data storage grnx:storage forceload.exchange.ptx if data storage grnx:storage forceload.exchange.ptz store result score .temp.toint grnx.const run data get storage grnx:storage forceload.exchange.ptx
execute if data storage grnx:storage forceload.exchange.ptx if data storage grnx:storage forceload.exchange.ptz store result storage grnx:storage forceload.exchange.ptx int 1 run scoreboard players get .temp.toint grnx.const


execute if data storage grnx:storage forceload.exchange.ptx if data storage grnx:storage forceload.exchange.ptz store result score .temp.toint grnx.const run data get storage grnx:storage forceload.exchange.ptz
execute if data storage grnx:storage forceload.exchange.ptx if data storage grnx:storage forceload.exchange.ptz store result storage grnx:storage forceload.exchange.ptz int 1 run scoreboard players get .temp.toint grnx.const


