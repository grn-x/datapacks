#entry point for the replant functionality; executed through any_mined predicate matching in tick, then crop_mined predicate in succeeding any_mined_dispatch function
execute as @s if predicate grnx:ench/repl/hoe_hand_replant_ench run function grnx:ench/replant/detect_crop_type

execute as @s run function grnx:ench/replant/end_algo