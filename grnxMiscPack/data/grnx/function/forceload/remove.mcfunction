# entrypoint, instead of macroing this we expect forceload.exchange to be filled with meaningful data!

function grnx:forceload/private/storage_to_int

#if both are set, we must remove the area, else we only remove the single chunk containing the pos
execute if data storage grnx:storage forceload.exchange.ptx if data storage grnx:storage forceload.exchange.ptz run function grnx:forceload/private/remove_area_macro with storage grnx:storage forceload.exchange

execute unless data storage grnx:storage forceload.exchange.ptx unless data storage grnx:storage forceload.exchange.ptz run function grnx:forceload/private/remove_pos_macro with storage grnx:storage forceload.exchange

#from the main reload function; we show the optional ptx ptz types but remove them later because they act as flags

#used to load blocks far away. because minecraft is non blocking in nature we cant just await the function but have to let it call us back after the chunk has been loaded
#px and pz are the single block coordinates, ptx and ptz are optional, if both are also present they directly define an area
data modify storage grnx:storage forceload.exchange set value {px:0d, pz:0d, ptx:0d, ptz:0d, callback:"",waystone:1b, dimension:"minecraft:overworld"}
#explicitly remove because we check for these values to determine wheather to load an area or just a pos
data remove storage grnx:storage forceload.exchange.ptx
data remove storage grnx:storage forceload.exchange.ptz
#im lazy, inside the modularized forceload functions we already have access to the raw scoreboard position data
#this flag makes use of that; we in and decrease slightly to ensure that everything works even if the waystone spawns at a chunkborder
data remove storage grnx:storage forceload.exchange.waystone