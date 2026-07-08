#entry point called by the main tick loop after a change to the log scoreboards was detected
execute as @s if predicate grnx:ench/tree/axe_mainhand_timber_ench if predicate grnx:sneaking run function grnx:ench/tree/validate_dispatch
#execute as @s if predicate grnx:ench/tree/axe_mainhand_timber_ench run function grnx:ench/tree/validate_dispatch
execute as @s if predicate grnx:ench/tree/axe_mainhand_timber_ench unless predicate grnx:sneaking run title @s actionbar {"text":"[Timber] To activate, sneak while mining the stem of a natural tree!",color:"gray"}
execute as @s run function grnx:ench/tree/end_algo