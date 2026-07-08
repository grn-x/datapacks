#expects way.cmp to be filled with meaningful data, mostly the iter value
$execute unless data storage grnx:storage way.data[$(iter)] run return 1

#here the element exists, its iter value however will be wrong
#the value previously being written in this index should be one too high, this will correct it:
$data modify storage grnx:storage way.data[$(iter)].w_iter set value $(iter)
$data modify storage grnx:storage way.data[$(iter)].w_trigger set value $(trigger)


#we increment and recurse:

execute store result score .way.storage.iterator grnx.const run data get storage grnx:storage way.cmp.iter
scoreboard players add .way.storage.iterator grnx.const 1
execute store result storage grnx:storage way.cmp.iter int 1 run scoreboard players get .way.storage.iterator grnx.const

scoreboard players add .way.storage.iterator grnx.const 250
execute store result storage grnx:storage way.cmp.trigger int 1 run scoreboard players get .way.storage.iterator grnx.const


return run function grnx:way/block/arraymgmt/loop with storage grnx:storage way.cmp