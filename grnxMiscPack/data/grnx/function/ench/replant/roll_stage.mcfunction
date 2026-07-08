# grnx:ench/replant/roll_stage
# called from cut.mcfunction only after a successful seed/product consumption

# needs c_max_age and writes the chosen age for the new crop into c_result_age
# if the enchantment level is 1 or max ceiling for the randomized roll is still 0 
# (if for example the growth state range is small enough that when multiplied by the level and divided by 5 still equals 0)
# we exit the method prematurely as a fail, the calling cut function in this case plants the respective crop automatically with age 0
#
# if this method doesnt return a fail, we dont plant the crop in the calling cut function, but invoke it ourselves through roll_stage_macro 
# (sets randomized age between 0 and our calculated ceiling)
# because i want unobtainable higher enchantments to also yield better results we dont cap the ceiling, but clamp the output down afterwards, also see the roll_stage_macro


# level <=1 always plants age 0, we return a fail for the calling cut function to detect that
execute if score grnx.ench.repl.enchantment_lvl grnx.const matches ..1 run data modify storage grnx:storage ench.repl.current.c_result_age set value 0
execute if score grnx.ench.repl.enchantment_lvl grnx.const matches ..1 run return fail

# pull this crop's max_age out of storage for arithmetic
execute store result score grnx.ench.repl.roll.max_age grnx.const run data get storage grnx:storage ench.repl.current.c_max_age

# cap = max_age - 1; this matters in our reference max possible survival enchantment where dont want it to plant mature crops
# of course as can be seen in the formula below, enchantments higher than 5 do exceed this, but thats wanted behaviour
scoreboard players remove grnx.ench.repl.roll.max_age grnx.const 1

# ceiling = floor(cap * level / 5) so that level 5 gives exactly cap for every crop regardless of its own
                # alternative idea ceil (cap * level * level / 25) but it just thins out the middle, would make sense if our crops had more stages than 7

scoreboard players operation grnx.ench.repl.roll.ceiling grnx.const = grnx.ench.repl.roll.max_age grnx.const
scoreboard players operation grnx.ench.repl.roll.ceiling grnx.const *= grnx.ench.repl.enchantment_lvl grnx.const
scoreboard players operation grnx.ench.repl.roll.ceiling grnx.const /= grnx.ench.repl.roll.five grnx.const


# a ceiling of 0 would make "random value 0..0" a zero-width range throws errors in vanilla 
# so we return a fail and let the default stage 0 expression in cut.mcfcuntion take care of this
execute if score grnx.ench.repl.roll.ceiling grnx.const matches ..0 run data modify storage grnx:storage ench.repl.current.c_result_age set value 0
execute if score grnx.ench.repl.roll.ceiling grnx.const matches ..0 run return fail

#here everything worked, we call the roll_stage_macro function which returns a (linearly distributed i think?) random value between 0 and cap
# it also takes care of limiting the max output by taking the min(max_age, output) so that no errors are thrown. for larger numbers by using bigger enchantments
# numbers higher than max age get increasingly common!
# roll_stage_macro then also calls place_stage_macro with the capped max age. returning a value 1 / true here is important, we signal to the cut function that
# we ourselves take care of placing the correctly aged crop
execute store result storage grnx:storage ench.repl.current.c_roll_ceiling int 1 run scoreboard players get grnx.ench.repl.roll.ceiling grnx.const
function grnx:ench/replant/roll_stage_macro with storage grnx:storage ench.repl.current
return 1

