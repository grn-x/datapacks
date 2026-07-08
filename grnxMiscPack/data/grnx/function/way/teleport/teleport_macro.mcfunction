# Teleport the player to the validated safe position
# to be used with the way.teleport
#tellraw @s [{"text":"Found safe spot near ","color":green},{"nbt":"way.teleport.t_name","storage":"grnx:storage","color":"dark_red"}]
$tellraw @s [{"text":"Found safe spot near ","color":green},{"text":"$(t_name)","color":"dark_red"}]

$execute in $(dimension) run tp @s $(safe_x) $(safe_y) $(safe_z)
playsound minecraft:entity.enderman.teleport master @s