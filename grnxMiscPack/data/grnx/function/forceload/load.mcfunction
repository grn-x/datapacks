# entrypoint, instead of macroing this we expect forceload.exchange to be filled with meaningful data!
# the callback supplied should itself include a call to the remove function in order to clear these ram consuming chunks after action

#forceloads the chunk that contains px and pz or the direct area if ptx and ptz are defined

function grnx:forceload/private/storage_to_int

#if both are set, we can load the area, else we only load the pos
execute if data storage grnx:storage forceload.exchange.ptx if data storage grnx:storage forceload.exchange.ptz run function grnx:forceload/private/load_area_macro with storage grnx:storage forceload.exchange

execute unless data storage grnx:storage forceload.exchange.ptx unless data storage grnx:storage forceload.exchange.ptz run function grnx:forceload/private/load_pos_macro with storage grnx:storage forceload.exchange


#now we start the test, if the chunks are loaded and in a few ticks we notify the original sequence via the callback
function grnx:forceload/private/check_macro with storage grnx:storage forceload.exchange