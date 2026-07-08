# Remove one from the raycast limit
scoreboard players remove .raycastLimit grnx.raycast.raycast 1
scoreboard players remove .raycastParticleStart grnx.raycast.raycast 1

# Optional: display a particle
execute if score .raycastParticleStart grnx.raycast.raycast matches ..1 run particle minecraft:flame

# Check if the raycast has hit an entity's hitbox
execute positioned ~-.99 ~-.99 ~-.99 as @e[dx=0,tag=!raycaster] positioned ~.99 ~.99 ~.99 as @s[dx=0] run return run function grnx:raycast/hit

# Wall hit check
#execute unless block ~ ~ ~ #minecraft:replaceable run return run function example:hit 
execute unless block ~ ~ ~ #minecraft:replaceable positioned ~ ~1 ~ run return run function grnx:raycast/hit


# Continue raycast if still valid
execute if score .raycastLimit grnx.raycast.raycast matches 1.. positioned ^ ^ ^0.1 run function grnx:raycast/raycast


# If the raycast has not hit a wall, and the limit has not been reached, move the raycast forward and run the function again
#execute if block ~ ~ ~ #minecraft:replaceable if score .raycastLimit raycast matches 1.. positioned ^ ^ ^0.1 run function example:raycast