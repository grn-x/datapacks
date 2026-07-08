# called by  ~validate_dispatch~ *detect_crop_type*, used to figure out which type of crop is being mined, loops through all crop 
#types and leaves after having set the score to the right type

# Macro input: {c_iterator, c_selected_id, c_max_val}

# Fetch the crop entry at the current index into a scratch slot
$data modify storage grnx:storage ench.repl.iter set from storage grnx:storage ench.repl.main[$(c_iterator)]

# check if @s has score >= 1 for this wood type
# needs a second macro call because t_score is now only known inside ench.repl.iter
function grnx:ench/replant/detect/detect_check_macro with storage grnx:storage ench.repl.iter

# if c_selected_id is no longer -1, the crop type was found and we exit
execute unless data storage grnx:storage ench.repl.meta{c_selected_id:-1} run return 0
#return fail? TODO

# we also stop if the iterator has reached max 
$execute if score grnx.ench.repl.iterator grnx.const matches $(c_max_val).. run return 0
#return fail? TODO

# for incrementing the iterator we have to use scoreboard arithmetics and then write back into storage for macros >:O
scoreboard players add grnx.ench.repl.iterator grnx.const 1
execute store result storage grnx:storage ench.repl.meta.c_iterator int 1 run scoreboard players get grnx.ench.repl.iterator grnx.const
# Recurse with updated meta
function grnx:ench/replant/detect/detect_recursive_macro with storage grnx:storage ench.repl.meta