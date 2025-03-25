execute as @s at @s run summon armor_stand ~ ~10 ~ {NoGravity:1b,Invulnerable:1b, Invisible:1b, Tags:["grnx_enc_arrowstorm_turret"],Rotation:[0f,0f]} 

execute as @s at @s run function grnx_enc:strike_arrowstorm

kill @n[tag=grnx_enc_arrowstorm_turret]