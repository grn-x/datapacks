#tp @p[tag=grnx.ench.flak.raycaster] ~ ~ ~
execute at @p[distance=..2, tag=!grnx.ench.flak.raycaster] run summon lightning_bolt

#no longer needed see below
#tag @p[distance=..2] add grnx.ench.flak.disabled

execute as @p[distance=..2, tag=!grnx.ench.flak.raycaster] if items entity @s armor.chest minecraft:elytra[minecraft:glider] run item modify entity @s armor.chest {function:"minecraft:set_components",components:{"!minecraft:glider":{}}}

#execute as @a[tag=no_elytra] if items entity @s armor.chest minecraft:elytra[minecraft:glider] run item modify entity @s armor.chest {function:"minecraft:set_components",components:{"!minecraft:glider":{}}}

# see cooldown_tick on why were not using our scheduler anymore
#data modify storage grnx:storage ench.flak.scheduler.lvl1.uuids append from entity @p[distance=..2] UUID
#schedule function grnx:ench/flak/scheduler/clear_tag 2s

#base time are 2s; we multiply per level
scoreboard players set @p[distance=..2, tag=!grnx.ench.flak.raycaster] grnx.ench.flak.cooldown 40

# cooldown multiplied per level :D
# we take the base cooldown of 40 ticks: (40*(interception_lvl+1))/(flak_lvl+1)
execute store result score grnx.ench.flak.enchantment_lvl grnx.const run data get entity @s SelectedItem.components."minecraft:enchantments"."grnx:interception"
scoreboard players add grnx.ench.flak.enchantment_lvl grnx.const 1

scoreboard players operation @p[distance=..2, tag=!grnx.ench.flak.raycaster] grnx.ench.flak.cooldown *= grnx.ench.flak.enchantment_lvl grnx.const


execute store result score grnx.ench.resi.enchantment_lvl grnx.const run data get entity @p[distance=..2, tag=!grnx.ench.flak.raycaster] equipment.legs.components."minecraft:enchantments"."grnx:resilience"

scoreboard players add grnx.ench.resi.enchantment_lvl grnx.const 1


scoreboard players operation @p[distance=..2, tag=!grnx.ench.flak.raycaster] grnx.ench.flak.cooldown /= grnx.ench.resi.enchantment_lvl grnx.const


#execute if score @s grnx.ench.flak.cooldown matches ..0 run scoreboard players set @s grnx.ench.flak.cooldown 0
#tellraw @a [{"score":{"name":"@p[distance=..2, tag=!grnx.ench.flak.raycaster]","objective":"grnx.ench.flak.cooldown"}}]



#this would multiply also the already existing cooldown, something like +40 x5 for every existing value; in 10 consecutive hits wed cause an integer overflow :O
# see above: make the cooldown non stackeable
