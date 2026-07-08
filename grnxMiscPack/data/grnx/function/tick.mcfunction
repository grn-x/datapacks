# tick function
# Detect carrot-on-a-stick use

#execute as @a[scores={grnx.raycast.useStick=1..}] at @s run function grnx:raycast/start



execute as @a if predicate grnx:ench/any_mined run function grnx:any_mined_dispatch

# Poll waystone keyboard 
execute as @a[scores={grnx.way.kb.trigger=1..}] run function grnx:dialog/way/internal/process



# reenable elytra for everyone
execute as @a[scores={grnx.ench.flak.cooldown=0}] if items entity @s armor.chest minecraft:elytra[!minecraft:glider] run item modify entity @s armor.chest {function:"minecraft:set_components",components:{"minecraft:glider":{}}}

execute as @a[scores={grnx.ench.flak.cooldown=1..}] run function grnx:ench/flak/cooldown_tick

# and the advancement triggers