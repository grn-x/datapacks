# entry point called from log_mined when axe+sneak predicate passes
# detects which wood type was mined, then hands off to the fill system

# Tag @s (still the player here) as the felling actor
# Once fill/cut starts summoning markers, @s is reassigned to each new marker, so this is the last point where @s reliably refers to the player!
# using the tag would be possible; the chance of collision is small since all of this happens in a single tick; see the timings in log_mined.mcfunction
# leaf_break reads this tag back to get the player's mainhand item for Fortune-aware loot

#removed again in end_algo

tag @s add grnx.ench.tree.actor

# reset detection state
data modify storage grnx:storage ench.tree.meta.t_iterator set value 0
data modify storage grnx:storage ench.tree.meta.t_selected_id set value -1
scoreboard players set grnx.ench.tree.iterator grnx.const 0

# recurse through all tree types to find which score is >= 1
function grnx:ench/tree/detect_recursive_macro with storage grnx:storage ench.tree.meta

# abort if no type matched (race condition or creative mining perhaps?)
execute if data storage grnx:storage ench.tree.meta{t_selected_id:-1} run return fail

# copy the matched entry into ench.tree.current
function grnx:ench/tree/copy_current_macro with storage grnx:storage ench.tree.meta

# find the freshly dropped item entity and snap to block center to run fill/cut from the mined block's position
function grnx:ench/tree/locate_drop_macro with storage grnx:storage ench.tree.current
