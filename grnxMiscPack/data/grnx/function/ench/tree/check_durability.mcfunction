# Called as: 'execute as @s unless function grnx:ench/tree/check_durability run return fail'
# Returns 1/success if the swing is allowed to proceed and wear can be applied
# or fails if there isn't enough durability left, or a non registered axe is used, in which case it tellraws to everyone or plays a breaking sound to signal to the user

#TODO comment this mess out

execute if data storage grnx:storage ench.tree.settings{debug:1b} if items entity @s weapon.mainhand *[minecraft:unbreakable] run tellraw @a [{"text":"[tree debug][check_durability] unbreakable item, skipping","color":"gray"}]
execute if items entity @s weapon.mainhand *[minecraft:unbreakable] run return 1


scoreboard players set grnx.ench.tree.unbreaking_lvl grnx.const 0
execute store result score grnx.ench.tree.unbreaking_lvl grnx.const run data get entity @s SelectedItem.components."minecraft:enchantments"."minecraft:unbreaking"

scoreboard players set grnx.ench.tree.divisor grnx.const 1
scoreboard players operation grnx.ench.tree.divisor grnx.const += grnx.ench.tree.unbreaking_lvl grnx.const

scoreboard players set grnx.ench.tree.two grnx.const 2
scoreboard players operation grnx.ench.tree.cost grnx.const = grnx.ench.tree.damage grnx.const
scoreboard players operation grnx.ench.tree.cost grnx.const *= grnx.ench.tree.two grnx.const
scoreboard players operation grnx.ench.tree.cost grnx.const += grnx.ench.tree.divisor grnx.const
scoreboard players operation grnx.ench.tree.two_divisor grnx.const = grnx.ench.tree.divisor grnx.const
scoreboard players operation grnx.ench.tree.two_divisor grnx.const *= grnx.ench.tree.two grnx.const
scoreboard players operation grnx.ench.tree.cost grnx.const /= grnx.ench.tree.two_divisor grnx.const

execute if data storage grnx:storage ench.tree.settings{debug:1b} run tellraw @a [{"text":"[tree debug][check_durability] unbreaking_lvl="},{"score":{"name":"grnx.ench.tree.unbreaking_lvl","objective":"grnx.const"}},{"text":" damage="},{"score":{"name":"grnx.ench.tree.damage","objective":"grnx.const"}},{"text":" cost="},{"score":{"name":"grnx.ench.tree.cost","objective":"grnx.const"}}]


scoreboard players set grnx.ench.tree.has_explicit_max grnx.const 0
execute store success score grnx.ench.tree.has_explicit_max grnx.const if data entity @s SelectedItem.components."minecraft:max_damage"
execute if score grnx.ench.tree.has_explicit_max grnx.const matches 1 run execute store result score grnx.ench.tree.max_damage grnx.const run data get entity @s SelectedItem.components."minecraft:max_damage"

scoreboard players set grnx.ench.tree.axe_found grnx.const 0
execute if score grnx.ench.tree.has_explicit_max grnx.const matches 0 run data modify storage grnx:storage ench.tree.work.axe_id set from entity @s SelectedItem.id
execute if score grnx.ench.tree.has_explicit_max grnx.const matches 0 run function grnx:ench/tree/check_durability_lookup_macro with storage grnx:storage ench.tree.work

execute if data storage grnx:storage ench.tree.settings{debug:1b} run tellraw @a [{"text":"[tree debug][check_durability] has_explicit_max="},{"score":{"name":"grnx.ench.tree.has_explicit_max","objective":"grnx.const"}},{"text":" axe_found="},{"score":{"name":"grnx.ench.tree.axe_found","objective":"grnx.const"}},{"text":" max_damage="},{"score":{"name":"grnx.ench.tree.max_damage","objective":"grnx.const"}}]

execute unless score grnx.ench.tree.has_explicit_max grnx.const matches 1 unless score grnx.ench.tree.axe_found grnx.const matches 1 run return run tellraw @a {"text":"[Timber] You are holding an unregistered axe; Applying the accumulative mined block damage to this item wont work!", color:"red"}
#TODO FIX


scoreboard players set grnx.ench.tree.item_damage grnx.const 0
execute store result score grnx.ench.tree.item_damage grnx.const run data get entity @s SelectedItem.components."minecraft:damage"

scoreboard players operation grnx.ench.tree.remaining grnx.const = grnx.ench.tree.max_damage grnx.const
scoreboard players operation grnx.ench.tree.remaining grnx.const -= grnx.ench.tree.item_damage grnx.const

execute if data storage grnx:storage ench.tree.settings{debug:1b} run tellraw @a [{"text":"[tree debug][check_durability] item_damage="},{"score":{"name":"grnx.ench.tree.item_damage","objective":"grnx.const"}},{"text":" remaining="},{"score":{"name":"grnx.ench.tree.remaining","objective":"grnx.const"}},{"text":" need >"},{"score":{"name":"grnx.ench.tree.cost","objective":"grnx.const"}}]

execute if score grnx.ench.tree.remaining grnx.const <= grnx.ench.tree.cost grnx.const run playsound minecraft:entity.item.break player @s ~ ~ ~ 1 1
execute if score grnx.ench.tree.remaining grnx.const <= grnx.ench.tree.cost grnx.const run return fail


scoreboard players operation grnx.ench.tree.item_damage grnx.const += grnx.ench.tree.cost grnx.const
#again unable to modify player data? why fail silently in a execute store then? thanks 
#execute store result entity @s SelectedItem.components."minecraft:damage" int 1 run scoreboard players get grnx.ench.tree.item_damage grnx.const
execute store result storage grnx:storage ench.tree.work.item_damage int 1 run scoreboard players get grnx.ench.tree.item_damage grnx.const
function grnx:ench/tree/check_durability_macro with storage grnx:storage ench.tree.work 

execute if data storage grnx:storage ench.tree.settings{debug:1b} run tellraw @a [{"text":"[tree debug][check_durability] item_damage now "},{"score":{"name":"grnx.ench.tree.item_damage","objective":"grnx.const"}}]
return 1