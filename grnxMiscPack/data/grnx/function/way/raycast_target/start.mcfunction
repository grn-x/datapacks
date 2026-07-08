
# Tag the raycaster
tag @s add grnx.way.raycaster

# Set the maximum distance
scoreboard players set .way.raycastLimit grnx.raycast.raycast 1000

# Begin the raycast function
execute at @s anchored eyes positioned ^ ^ ^.1 run function grnx:way/raycast_target/raycast

# Remove the tag from the raycaster
tag @s remove grnx.way.raycaster