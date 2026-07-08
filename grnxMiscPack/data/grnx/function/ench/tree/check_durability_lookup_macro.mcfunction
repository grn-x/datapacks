# macroed: expects a namespaced string like "minecraft:netherite_axe" from ench.tree.work.axe_id (interpreted and saved in the lookup table without the quotes
# Looks up max_damage in the static ench.tree.axes table built in load.mcfunction
# sets grnx.ench.tree.max_damage and grnx.ench.tree.axe_found 
$execute store result score grnx.ench.tree.max_damage grnx.const store success score grnx.ench.tree.axe_found grnx.const run data get storage grnx:storage ench.tree.axes.$(axe_id)