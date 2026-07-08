#expects way.cmp to be filled with meaningful data, mostly the iter value


function grnx:way/block/arraymgmt/remove_idx_macro with storage grnx:storage way.cmp

#now we need to update all following elements!
#the iter value in each index does not correspond to its place in the array anymore because through the removal all later 
#elements "slid one place to the left" while their containing indecies stayed the same

#to do this we simply loop through all remaining elements starting with the iterator value

#the iterator will be correct, but we also need to sync w_trigger:

execute store result score .way.storage.iterator grnx.const run data get storage grnx:storage way.cmp.iter
scoreboard players add .way.storage.iterator grnx.const 250
execute store result storage grnx:storage way.cmp.trigger int 1 run scoreboard players get .way.storage.iterator grnx.const


function grnx:way/block/arraymgmt/loop with storage grnx:storage way.cmp