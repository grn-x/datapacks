execute if score grnx.ench.tree.iteration grnx.const matches 2.. run function grnx:ench/tree/fill/validate_main
execute if score grnx.ench.tree.iteration grnx.const matches 1.. if score grnx.ench.tree.max_branch grnx.const matches 1.. run execute positioned ~1 ~ ~ run function grnx:ench/tree/fill/log_check_pos_branch with storage grnx:storage ench.tree.work
execute if score grnx.ench.tree.iteration grnx.const matches 1.. if score grnx.ench.tree.max_branch grnx.const matches 1.. run execute positioned ~-1 ~ ~ run function grnx:ench/tree/fill/log_check_pos_branch with storage grnx:storage ench.tree.work
execute if score grnx.ench.tree.iteration grnx.const matches 1.. if score grnx.ench.tree.max_branch grnx.const matches 1.. run execute positioned ~ ~ ~1 run function grnx:ench/tree/fill/log_check_pos_branch with storage grnx:storage ench.tree.work
execute if score grnx.ench.tree.iteration grnx.const matches 1.. if score grnx.ench.tree.max_branch grnx.const matches 1.. run execute positioned ~ ~ ~-1 run function grnx:ench/tree/fill/log_check_pos_branch with storage grnx:storage ench.tree.work
scoreboard players add grnx.ench.tree.iteration grnx.const 1
execute positioned ~ ~1 ~ run function grnx:ench/tree/fill/log_check_pos with storage grnx:storage ench.tree.work
execute if score grnx.ench.tree.diagonal_up grnx.const matches 1 run execute positioned ~1 ~1 ~ run function grnx:ench/tree/fill/log_check_pos with storage grnx:storage ench.tree.work
execute if score grnx.ench.tree.diagonal_up grnx.const matches 1 run execute positioned ~-1 ~1 ~ run function grnx:ench/tree/fill/log_check_pos with storage grnx:storage ench.tree.work
execute if score grnx.ench.tree.diagonal_up grnx.const matches 1 run execute positioned ~ ~1 ~1 run function grnx:ench/tree/fill/log_check_pos with storage grnx:storage ench.tree.work
execute if score grnx.ench.tree.diagonal_up grnx.const matches 1 run execute positioned ~ ~1 ~-1 run function grnx:ench/tree/fill/log_check_pos with storage grnx:storage ench.tree.work
execute if score grnx.ench.tree.diagonal_side grnx.const matches 1 run execute positioned ~1 ~1 ~1 run function grnx:ench/tree/fill/log_check_pos with storage grnx:storage ench.tree.work
execute if score grnx.ench.tree.diagonal_side grnx.const matches 1 run execute positioned ~-1 ~1 ~1 run function grnx:ench/tree/fill/log_check_pos with storage grnx:storage ench.tree.work
execute if score grnx.ench.tree.diagonal_side grnx.const matches 1 run execute positioned ~1 ~1 ~-1 run function grnx:ench/tree/fill/log_check_pos with storage grnx:storage ench.tree.work
execute if score grnx.ench.tree.diagonal_side grnx.const matches 1 run execute positioned ~-1 ~1 ~-1 run function grnx:ench/tree/fill/log_check_pos with storage grnx:storage ench.tree.work
