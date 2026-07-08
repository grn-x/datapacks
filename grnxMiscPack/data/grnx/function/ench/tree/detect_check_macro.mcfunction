# Macro input: {t_score, t_id, ...}
# If @s has >= 1 on this wood t_id gets written into ench.tree.meta as the result, where it then is also read out by the parent function to possibly stop recursion
# called by detect recursive 
$execute if score @s $(t_score) matches 1.. run data modify storage grnx:storage ench.tree.meta.t_selected_id set value $(t_id)