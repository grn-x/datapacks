scoreboard players remove .ench.flak.raycastLimit grnx.raycast.raycast 1
scoreboard players remove .ench.flak.raycastParticleStart grnx.raycast.raycast 1

execute if score .ench.flak.raycastParticleStart grnx.raycast.raycast matches ..1 run particle minecraft:flame

# Check if the raycast has hit an entity's hitbox
#execute positioned ~-.99 ~-.99 ~-.99 as @e[dx=0,tag=!grnx.ench.flak.raycaster] positioned ~.99 ~.99 ~.99 as @s[dx=0] run return run function grnx:ench/flak/raycast/hit

# Check if the raycast is near an entities hitbox
execute at @n[distance=..2,tag=!grnx.ench.flak.raycaster] as @s run return run function grnx:ench/flak/raycast/hit


# Wall hit check
#execute unless block ~ ~ ~ #minecraft:replaceable run return run function example:hit 
execute unless block ~ ~ ~ #minecraft:replaceable positioned ~ ~1 ~ run return run function grnx:ench/flak/raycast/hit


# Continue raycast if still valid
execute if score .ench.flak.raycastLimit grnx.raycast.raycast matches 1.. positioned ^ ^ ^0.1 run function grnx:ench/flak/raycast/raycast


# If the raycast has not hit a wall, and the limit has not been reached, move the raycast forward and run the function again
#execute if block ~ ~ ~ #minecraft:replaceable if score .raycastLimit raycast matches 1.. positioned ^ ^ ^0.1 run function example:raycast