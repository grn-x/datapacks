#helper function to tag the raycast' interaction entity
#because we cant easily pass around references between functions 
# and because it is a pain to always have to switch between possibly volatile selectors i seem to fucking require thousands of helper functions and macros 


#gets executed after a raycast and at the raycast hit to identify the nearest interaction
#tag @n[type=interaction, tag=grnx.waystone.block.interact] add grnx.waystone.block.interact.temp_selector
tag @e[type=interaction, tag=grnx.waystone.block, sort=nearest,limit=2,distance=..2] add grnx.waystone.block.interact.temp_selector

#all of this seems so fucking unstable, so many possible, though unlikely race conditions, this stresses me out so much i think i should quit