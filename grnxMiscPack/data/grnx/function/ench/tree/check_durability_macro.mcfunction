# macroed: expects item_damage from ench.tree.work
# item modify (didnt even know this existed) because player entity NBT cannot be written directly and data modify doesnt work D:

#$execute if items entity @s weapon.mainhand *[minecraft:damage~{durability:{min:$(durability_threshold)}}] run return 1
$item modify entity @s weapon.mainhand {function:"minecraft:set_components", components:{"minecraft:damage":$(item_damage)}}
return fail