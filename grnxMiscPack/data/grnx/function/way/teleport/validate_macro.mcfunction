scoreboard players set grnx.way.validate.result grnx.const 0
##$execute if score grnx.way.validate.result grnx.const matches 0 positioned $(t_x) $(t_y) $(t_z) run tp grn_x ~ ~ ~

# Y + 0 player stands beside waystone base
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~ ~ ~-1 run function grnx:way/teleport/check_spot
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~ ~ ~1 run function grnx:way/teleport/check_spot
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~1 ~ ~ run function grnx:way/teleport/check_spot
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~-1 ~ ~ run function grnx:way/teleport/check_spot
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~ ~ ~ run function grnx:way/teleport/check_spot
#execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~1  ~ ~-1 run function grnx:way/teleport/check_spot
#execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~-1 ~ ~-1 run function grnx:way/teleport/check_spot
#execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~1  ~ ~1 run function grnx:way/teleport/check_spot
#execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~-1 ~ ~1 run function grnx:way/teleport/check_spot

#  Y - 1  
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~ ~-1 ~-1 run function grnx:way/teleport/check_spot
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~ ~-1 ~1 run function grnx:way/teleport/check_spot
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~1 ~-1 ~ run function grnx:way/teleport/check_spot
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~-1 ~-1 ~ run function grnx:way/teleport/check_spot
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~ ~-1 ~ run function grnx:way/teleport/check_spot
#execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~1  ~-1 ~-1 run function grnx:way/teleport/check_spot
#execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~-1 ~-1 ~-1 run function grnx:way/teleport/check_spot
#execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~1  ~-1 ~1 run function grnx:way/teleport/check_spot
#execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~-1 ~-1 ~1 run function grnx:way/teleport/check_spot

# Y + 1 
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~ ~1 ~-1 run function grnx:way/teleport/check_spot
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~ ~1 ~1 run function grnx:way/teleport/check_spot
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~1 ~1 ~ run function grnx:way/teleport/check_spot
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~-1 ~1 ~ run function grnx:way/teleport/check_spot
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~ ~1 ~ run function grnx:way/teleport/check_spot
#execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~1  ~1 ~-1 run function grnx:way/teleport/check_spot
#execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~-1 ~1 ~-1 run function grnx:way/teleport/check_spot
#execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~1  ~1 ~1 run function grnx:way/teleport/check_spot
#execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~-1 ~1 ~1 run function grnx:way/teleport/check_spot

# Y - 2 center column only
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~ ~-2 ~ run function grnx:way/teleport/check_spot

# Y + 2 center column only
$execute if score grnx.way.validate.result grnx.const matches 0 in $(dimension) positioned $(t_x) $(t_y) $(t_z) positioned ~ ~2 ~ run function grnx:way/teleport/check_spot


execute if score grnx.way.validate.result grnx.const matches 1 as @a[tag=grnx.way.teleporting,limit=1] run function grnx:way/teleport/teleport_macro with storage grnx:storage way.teleport
execute if score grnx.way.validate.result grnx.const matches 0 as @a[tag=grnx.way.teleporting,limit=1] run tellraw @s [{"text":"No safe spot near ","color":"red"},{"nbt":"way.teleport.t_name","storage":"grnx:storage","color":"dark_red"},{"text":" teleport cancelled.","color":"red"}]

tag @a[tag=grnx.way.teleporting] remove grnx.way.teleporting


#remove forceloaded chunks:
#data modify storage grnx:storage forceload.exchange set value {px:0d, pz:0d, ptx:0d, ptz:0d, callback:"schedule function grnx:way/teleport/validate 2t",waystone:1b}

#data modify storage grnx:storage forceload.exchange.px set from storage grnx:storage way.teleport.t_x
#data modify storage grnx:storage forceload.exchange.pz set from storage grnx:storage way.teleport.t_z

#TODO!
#hope that the forceload.exchange remains unchanged since loading so we can unload equally
function grnx:forceload/remove

#we need to remove the lock 
function grnx:dialog/way/release_lock
