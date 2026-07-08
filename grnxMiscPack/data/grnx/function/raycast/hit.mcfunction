#function grnx:raycast/hit/explosion
#function grnx:raycast/hit/dirt_replace_air
#function grnx:raycast/hit/air
#function grnx:raycast/hit/air_12
#execute unless items entity @p weapon.offhand * run function grnx:raycast/hit/grass_replace_air
#execute if items entity @p weapon.offhand * run function grnx:raycast/hit/air

execute if items entity @p weapon.mainhand oak_sapling run place feature minecraft:oak ~ ~ ~
execute if items entity @p weapon.mainhand dark_oak_sapling run place feature minecraft:dark_oak ~ ~ ~ 
execute if items entity @p weapon.mainhand birch_sapling run place feature minecraft:birch ~ ~ ~ 
execute if items entity @p weapon.mainhand spruce_sapling run place feature minecraft:spruce ~ ~ ~ 
execute if items entity @p weapon.mainhand spruce_log run place feature mega_spruce ~ ~ ~ 
execute if items entity @p weapon.mainhand jungle_log run place feature mega_jungle_tree ~ ~ ~ 
execute if items entity @p weapon.mainhand jungle_sapling run place feature jungle_tree ~ ~ ~ 

execute if items entity @p weapon.mainhand water_bucket run function grnx:raycast/hit/water
execute if items entity @p weapon.mainhand grass_block run function grnx:raycast/hit/grass_replace_air
execute unless items entity @p weapon.mainhand * run function grnx:raycast/hit/air

