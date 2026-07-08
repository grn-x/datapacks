

# grnx:way/destroy
# Call AS the interaction entity whose waystone should be removed.
# Delegates to grnx:way/block/remove.

execute as @e[limit=1,sort=nearest,distance=..0.9,tag=grnx.waystone.block.interact] at @s run function grnx:way/block/remove
