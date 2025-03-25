#execute as @a at @s run summon arrow ~ ~10 ~ {Motion:[0.0,-10.0,0.0],damage:10.0,Pickup:0,Life:69}
#execute as @a at @s positioned ^ ^ ^ run function grnx_enc:strike_arrowstorm

#summon arrow ~ ~10 ~ {Motion:[0.0,-10.0,0.0], Rotation:[0.0F,90.0F],damage:100.0, life:1100, Tags:["grnx_enc_arrowstorm_root", "grnx_enc_arrowstorm_root_child"]} 
# arrow max life = 1200
#execute as @s run function grnx_enc:strike_arrowspread

# Summon an invisible Armor Stand above the executor's head as the arrow turret
execute as @p at @s run summon armor_stand ~ ~2 ~ {NoGravity:1b,Invulnerable:1b, Tags:["grnx_enc_arrowstorm_turret"],Rotation:[0f,0f]} 
# marker:1b makes it invisible

# Start the recursive function
schedule function grnx_enc:strike_arrowspread 1t
