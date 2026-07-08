
tag @s add grnx.ench.flak.raycaster

scoreboard players set .ench.flak.raycastLimit grnx.raycast.raycast 10000
scoreboard players set .ench.flak.raycastParticleStart grnx.raycast.raycast 50

execute at @s anchored eyes positioned ^ ^ ^.1 run function grnx:ench/flak/raycast/raycast

tag @s remove grnx.ench.flak.raycaster