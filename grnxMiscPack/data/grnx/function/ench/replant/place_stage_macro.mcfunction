# called by roll_stage_macro if roll_stage didnt exit prematurely and set the age to 0,
# in which case the corresponding stage 0 command can be found inside the parent calling cut.mcfunction

$execute if score grnx.ench.repl.consumed grnx.const matches 1 run setblock ~ ~ ~ $(c_namespace):$(c_block)[age=$(c_result_age)]
$say placed with stage [age=$(c_result_age)]