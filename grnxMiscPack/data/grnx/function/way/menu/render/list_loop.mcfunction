#called by list.mcfunction
#calls the indexer with this storage's iterator; itself calling the list_skeleton_macro function with the right element, 
#which in turn appends this value(not string!) into the return register of way.listbuilder, which we then (dont have to fuse to a whole string! but..) can pass directly as a snbt (?) list into the macroed dialog
function grnx:way/menu/render/list_indexer_macro with storage grnx:storage way.listbuilder


#if iterator is greater / equal to the max value, because we test after the cycle is done this means were fully through
#send the built way.listbuilder.body to the list_render.macro and display the dialog
execute if score .way.storage.iterator grnx.const >= .way.storage.max grnx.const run return run return 1



#else we increment our iterator scoreboard resave it to the listbuilder
scoreboard players add .way.storage.iterator grnx.const 1
execute store result storage grnx:storage way.listbuilder.iterator int 1 run scoreboard players get .way.storage.iterator grnx.const

function grnx:way/menu/render/list_loop