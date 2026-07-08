# visits one candidate log position on the main stem
# macroed: expects ench.tree.work with block(, animation_block, leaves)
# must be the correct log type AND not already visited (no grnx.ench.tree.log marker within 0.1).
# resets branch counter, then summons a marker, tags it (log_marker_tag returns 1 always), and recurses

# similar to log_check_pos 

$execute unless block ~ ~ ~ minecraft:$(block) run return fail
execute if entity @e[type=marker, tag=grnx.ench.tree.log, distance=..0.1] run return fail

scoreboard players set grnx.ench.tree.branch grnx.const 0
execute summon marker \
    if function grnx:ench/tree/fill/log_marker_tag \
    run function grnx:ench/tree/fill/log_detect_main

# dont re-run log/stem/detect here
#for a straight 2x2 stem, once the 3 sibling corners of the base layer are tagged, each of the 4 tagged logs independently keeps checking the block directly above via the normal flood-fill,
# which should re-form the full 2x2 cross-section at every subsequent layer on its own

# re-invoking the corner check here probably causes redundant resource consumption from every log discovered up the trunk because tag_corner_N has no "already visited" guard
#execute if score grnx.ench.tree.stem grnx.const matches 1 run function grnx:ench/tree/log/stem/detect with storage grnx:storage ench.tree.work
