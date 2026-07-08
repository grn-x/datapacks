## waystone functionality

# placing block:
the shulker entity emulates a block, first spawning the initial interaction entity taking care of the interactable part and also spawning a display entity and hitbox if the action is permited 

upon placing the user is granted an advancement this trigger is used to instantiate the waystone creation

if the dialog is not currently locked and the user doesnt cancel or enter an empty string the stone can set itself up correctly

the function called by the advancement trigger is the place.mcfunction it spawns the display entity with the custom model and the barrier blocks for a realistic hitbox 

the dialog is described in the function/dialog/way readme



the interaction also works through an interaction trigger, though here the problem of the target entity arises. the advancement only identifies the executing entity, not the interaction entity that was clicked on. to mitigate this we raycast (simply choosing the nearest interaction could lead to fatal errors when for example standing in between two waystones!) and then identify the real target interaction. we then modify it to host a custom nbt tag storing the clicked players uuid. 

all next steps we no longer execute as the player but the clicked interaction. if we need to reference the player we select by using the stored uuid
/data get entity @n[type=minecraft:interaction] interaction.player

nah we cant fully use this, minecraft doesnt support custom nbt outside of the marker entities, we instead kind of rely on each interactions interaction.player tag

though we still need to raycast. we cannot for example clear every interactions interaction.player tag and then execute the click function and then select the interaction which contains the same uuid because this could disrupt parallel ongoing interactions elsewhere

to make our caller retrieval process more modular we abuse the interactions tag nbt (because we cant insert them elswhere) to save the name of the method to be called afterwards

i cant seem to find out the order, sometimes and in my production tests always alphabetical, though i somehow also found non alphabetical and insertion order in other cases

ill focus on alphabetical order and leave away the namespace such that the entity gets a tag starting with : placing it at index 0


the tagging is also not done, im unsure about its stability and i need the storage register anyways










some weird bug ive long not been able to explain that i just think found out has to do with these incredibly unlikely scenario of trying to place a new waystone while on the block next to you there is being one configured and while yours gets removed again because youre not permitted to and it accidentally also destroys the display entity of the other block

i think this is because i made the hitbox of the interaction entity slightly larger than a block/two blocks such that on the hitbox borders with the raycast some weird stuff can happen