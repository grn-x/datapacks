# Reset trigger
scoreboard players set @a grnx.raycast.useStick 0

# Tag the raycaster
tag @s add raycaster

# Set the maximum distance
scoreboard players set .raycastLimit grnx.raycast.raycast 10000
scoreboard players set .raycastParticleStart grnx.raycast.raycast 100

# Begin the raycast function
execute at @s anchored eyes positioned ^ ^ ^.1 run function grnx:raycast/raycast

# Remove the tag from the raycaster
tag @s remove raycaster