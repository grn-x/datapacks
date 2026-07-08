# Corner-detects the other 3 logs of a 2x2 stem at the current layer (~)
# expects ench.tree.work with block(, animation_block, leaves)
#
# Called once per cut by tree/fill/cut, at the mined origin only
# once the 3 base-layer siblings are tagged here, each of the resulting 4 markers independently propagates the normal flood-fill in log_detect_main
# which re-forms the full 2x2 cross-section at every subsequent layer on its own
#
# tag_corner_N also records which pattern matched into ench.tree.work.corner (1-4), so replant_stem can plant the saplings at the exact mined footprint
$execute if block ~1 ~ ~ minecraft:$(block) if block ~ ~ ~1 minecraft:$(block) if block ~1 ~ ~1 minecraft:$(block) run function grnx:ench/tree/log/stem/tag_corner_1 with storage grnx:storage ench.tree.work
$execute if block ~-1 ~ ~ minecraft:$(block) if block ~ ~ ~1 minecraft:$(block) if block ~-1 ~ ~1 minecraft:$(block) run function grnx:ench/tree/log/stem/tag_corner_2 with storage grnx:storage ench.tree.work
$execute if block ~1 ~ ~ minecraft:$(block) if block ~ ~ ~-1 minecraft:$(block) if block ~1 ~ ~-1 minecraft:$(block) run function grnx:ench/tree/log/stem/tag_corner_3 with storage grnx:storage ench.tree.work
$execute if block ~-1 ~ ~ minecraft:$(block) if block ~ ~ ~-1 minecraft:$(block) if block ~-1 ~ ~-1 minecraft:$(block) run function grnx:ench/tree/log/stem/tag_corner_4 with storage grnx:storage ench.tree.work
