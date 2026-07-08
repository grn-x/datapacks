# macroed: expects ench.tree.work with block(, animation_block, leaves)
# visits one candidate log position on a branch
# essentially same as log_check_pos but checks and increments the global branch counter


$execute unless block ~ ~ ~ minecraft:$(block) run return fail
execute if entity @e[type=marker, tag=grnx.ench.tree.log, distance=..0.1] run return fail

scoreboard players add grnx.ench.tree.branch grnx.const 1
execute if score grnx.ench.tree.branch grnx.const > grnx.ench.tree.max_branch grnx.const run return fail

execute summon marker \
    if function grnx:ench/tree/fill/log_marker_tag \
    run function grnx:ench/tree/fill/log_detect_main


# do not re-run log/stem/detect here; see log_check_pos.mcfunction.
#execute if score grnx.ench.tree.stem grnx.const matches 1 run function grnx:ench/tree/log/stem/detect with storage grnx:storage ench.tree.work
