# this replaces the potentially unstable scheduling functions; i desperately wanted to avoid putting any expressions in the tick function for performance purposes
# but wed have to take care of so many logging-out and server restarting edge case scenarios if we purely rely on a parallel scheduler 
# so instead we use a standard timer

#decrease timer by 1 tick
scoreboard players remove @s grnx.ench.flak.cooldown 1

#log the time left
title @s actionbar [{"text":"[Interception] Your Elytra is disabled for "}, {"score":{"name":"@s","objective":"grnx.ench.flak.cooldown"}}, {"text":" more ticks"}]

#is this bad possibly running every tick?
execute as @a[scores={grnx.ench.flak.cooldown=1..}] if items entity @s armor.chest minecraft:elytra[minecraft:glider] run item modify entity @s armor.chest {function:"minecraft:set_components",components:{"!minecraft:glider":{}}}


# we dont actually need to do anything, the two statements in tick should take care of everything
#execute as @s if score @s grnx.ench.flak.cooldown matches ..1 run 