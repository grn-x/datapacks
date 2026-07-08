
# macroed: ench.repl.current with c_roll_ceiling expected
#$execute store result storage grnx:storage ench.repl.current.c_result_age int 1 run random value 0..$(c_roll_ceiling)

#i dont fucking care well just use ceiling again 
$execute store result score grnx.ench.repl.roll.ceiling grnx.const run random value 0..$(c_roll_ceiling)

# clamp: guarantees the roll never exceeds cap, for both the level-5-exact case and any cheated level above it
#since we shouldnt be able to reach this anyways with normal enchantments we can raise the max age by 1; that way illegal enchantments spawn fully grown crops ... just for fun :D
scoreboard players add grnx.ench.repl.roll.max_age grnx.const 1
execute if score grnx.ench.repl.roll.ceiling grnx.const > grnx.ench.repl.roll.max_age grnx.const run scoreboard players operation grnx.ench.repl.roll.ceiling grnx.const = grnx.ench.repl.roll.max_age grnx.const

execute store result storage grnx:storage ench.repl.current.c_result_age int 1 run scoreboard players get grnx.ench.repl.roll.ceiling grnx.const

execute positioned ~ ~ ~ run function grnx:ench/replant/place_stage_macro with storage grnx:storage ench.repl.current