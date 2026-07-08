#expects a macro containing a 'UUID' key for the uuid like the interaction field interaction:{player: [I; ...]} 
#and a string referencing the method to call as that person

#$execute as @a[nbt={UUID:$(UUID)}] run function grnx$(func)

$execute as @s on target run function grnx$(func)