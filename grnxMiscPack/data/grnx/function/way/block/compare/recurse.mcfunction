#send the current index to the macro helper and let it write the current indecies xyz values to our storage:
function grnx:way/block/compare/retrieve_index_macro with storage grnx:storage way.cmp

#now ref_xyz and idx_xyz is filled. we can compare those, if all match we return, the iter value should already be enough
#if they dont match we increment the iter and recurse

# from load: 
#       scoreboard players set .way.cmp.refx grnx.const 0
#       scoreboard players set .way.cmp.refy grnx.const 0
#       scoreboard players set .way.cmp.refz grnx.const 0
#       
#       scoreboard players set .way.cmp.idxx grnx.const 0
#       scoreboard players set .way.cmp.idxy grnx.const 0
#       scoreboard players set .way.cmp.idxz grnx.const 0


execute store result score .way.cmp.refx grnx.const run data get storage grnx:storage way.cmp.ref_x
execute store result score .way.cmp.refy grnx.const run data get storage grnx:storage way.cmp.ref_y
execute store result score .way.cmp.refz grnx.const run data get storage grnx:storage way.cmp.ref_z

execute store result score .way.cmp.idxx grnx.const run data get storage grnx:storage way.cmp.idx_x
execute store result score .way.cmp.idxy grnx.const run data get storage grnx:storage way.cmp.idx_y
execute store result score .way.cmp.idxz grnx.const run data get storage grnx:storage way.cmp.idx_z

execute if score .way.cmp.refx grnx.const = .way.cmp.idxx grnx.const \
if score .way.cmp.refy grnx.const = .way.cmp.idxy grnx.const \
if score .way.cmp.refz grnx.const = .way.cmp.idxz grnx.const \
run return 1

#here we havent returned so we can test if we reached the last element already
# in that case we fail, if we didnt reach the end yet we increment and recurse
execute store result score .way.storage.max grnx.const run data get storage grnx:storage way.data[-1].w_iter

execute store result score .way.storage.iterator grnx.const run data get storage grnx:storage way.cmp.iter
execute if score .way.storage.max grnx.const = .way.storage.iterator grnx.const run return fail


scoreboard players add .way.storage.iterator grnx.const 1
execute store result storage grnx:storage way.cmp.iter int 1 run scoreboard players get .way.storage.iterator grnx.const

return run function grnx:way/block/compare/recurse