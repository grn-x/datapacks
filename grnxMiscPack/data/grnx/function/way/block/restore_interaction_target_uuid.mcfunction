#to be called as and at the interaction which was clicked
#this function is referenced by the on_interact.mcfunction being called through the raycast if an interaction was clicked but locked

#we restore the rightful last valid click target uuid from storage:
data modify entity @s interaction.player set from entity @s data.interaction.player.backup
