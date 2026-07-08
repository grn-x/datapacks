# entry point called from crop_mined when hoe enchantment predicate passes; similar code to ench/tree/validate_dispatch
# detects which crop type was mined


#removed again in end_algo

tag @s add grnx.ench.repl.actor

# reset detection state
data modify storage grnx:storage ench.repl.meta.c_iterator set value 0
data modify storage grnx:storage ench.repl.meta.c_selected_id set value -1
scoreboard players set grnx.ench.repl.iterator grnx.const 0

# recurse through all tree types to find which score is >= 1
function grnx:ench/replant/detect/detect_recursive_macro with storage grnx:storage ench.repl.meta

# abort if no type matched (race condition or creative mining perhaps?)
execute if data storage grnx:storage ench.repl.meta{c_selected_id:-1} run return fail

# copy the matched entry into ench.repl.current
function grnx:ench/replant/detect/copy_current_macro with storage grnx:storage ench.repl.meta




# find the freshly dropped item entity and snap to block center to run fill/cut from the mined block's position
function grnx:ench/replant/locate_drop_macro with storage grnx:storage ench.repl.current
