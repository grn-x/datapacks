# called by validate dispatch, used to figure out which type of wood is being cut, loops through all wood 
#types and leaves after having set the score to the right type

# Macro input: {t_iterator, t_selected_id, t_max_val}

# Fetch the tree entry at the current index into a scratch slot
$data modify storage grnx:storage ench.tree.iter set from storage grnx:storage ench.tree.main[$(t_iterator)]

# check if @s has score >= 1 for this wood type
# needs a second macro call because t_score is now only known inside ench.tree.iter
function grnx:ench/tree/detect_check_macro with storage grnx:storage ench.tree.iter

# if t_selected_id is no longer -1, the wood type was found and we exit
execute unless data storage grnx:storage ench.tree.meta{t_selected_id:-1} run return 0
#return fail? TODO

# we also stop if the iterator has reached max 
$execute if score grnx.ench.tree.iterator grnx.const matches $(t_max_val).. run return 0
#return fail? TODO

# for incrementing the iterator we have to use scoreboard arithmetics and then write back into storage for macros >:O
scoreboard players add grnx.ench.tree.iterator grnx.const 1
execute store result storage grnx:storage ench.tree.meta.t_iterator int 1 run scoreboard players get grnx.ench.tree.iterator grnx.const
# Recurse with updated meta
function grnx:ench/tree/detect_recursive_macro with storage grnx:storage ench.tree.meta