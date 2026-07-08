# Macro input: {c_score, c_id, ...}
# If @s has >= 1 on this crop c_id gets written into ench.repl.meta as the result, where it then is also read out by the parent function to possibly stop recursion
# called by detect recursive 
$execute if score @s $(c_score) matches 1.. run data modify storage grnx:storage ench.repl.meta.c_selected_id set value $(c_id)