# Loop to spawn 100 arrows with slight random spread
#execute as @a at @s run summon arrow ~ ~10 ~ {Motion:[0.1,-10.0,0.1],damage:10.0,Pickup:0,Life:5999}

#execute as @e[tag=grnx_enc_arrowstorm_root] at @s run function grnx_enc:strike_arrowspread
#summon arrow ~ ~10 ~ {Motion:[0.0,-10.0,0.0], Rotation:[0.0F,90.0F],damage:100.0, life:1100, Tags:["grnx_enc_arrowstorm_root_child"]} 

 #called by the arrow itself 

# Summon an arrow slightly offset from the previous one
#summon arrow ^ ^ ^ {Motion:[0.0,-10.0, 0.0], Rotation:[0.0F,90.0F],damage:100.0,Life:1100,Tags:["grnx_enc_arrowstorm_root_child"]}

# Slightly rotate & continue the recursion
#execute as @s at @s positioned ^ ^ ^0.5 run schedule function grnx_enc:strike_arrowspread 1t
#execute as @s at @s positioned ^0.5 ^ ^ run schedule function grnx_enc:strike_arrowspread 1t
#execute as @s at @s positioned ^0.5 ^ ^0.5 run schedule function grnx_enc:strike_arrowspread 1t


#execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.0,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
#execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.0,-10.0,0.5],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
#execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.5,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
#execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.5,-10.0,0.5],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}


execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[1.0,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.707,-10.0,0.707],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.0,-10.0,1.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.707,-10.0,0.707],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-1.0,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.707,-10.0,-0.707],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.0,-10.0,-1.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.707,-10.0,-0.707],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.0,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[1.848,-10.0,0.765],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[1.414,-10.0,1.414],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.765,-10.0,1.848],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.0,-10.0,2.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.765,-10.0,1.848],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-1.414,-10.0,1.414],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-1.848,-10.0,0.765],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.0,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-1.848,-10.0,-0.765],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-1.414,-10.0,-1.414],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.765,-10.0,-1.848],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.0,-10.0,-2.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.765,-10.0,-1.848],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[1.414,-10.0,-1.414],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[1.848,-10.0,-0.765],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[3.0,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.898,-10.0,0.776],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.598,-10.0,1.5],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.121,-10.0,2.121],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[1.5,-10.0,2.598],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.776,-10.0,2.898],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.0,-10.0,3.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.776,-10.0,2.898],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-1.5,-10.0,2.598],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.121,-10.0,2.121],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.598,-10.0,1.5],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.898,-10.0,0.776],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-3.0,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.898,-10.0,-0.776],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.598,-10.0,-1.5],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.121,-10.0,-2.121],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-1.5,-10.0,-2.598],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.776,-10.0,-2.898],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.0,-10.0,-3.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.776,-10.0,-2.898],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[1.5,-10.0,-2.598],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.121,-10.0,-2.121],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.598,-10.0,-1.5],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.898,-10.0,-0.776],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[4.0,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[3.923,-10.0,0.78],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[3.696,-10.0,1.531],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[3.326,-10.0,2.222],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.828,-10.0,2.828],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.222,-10.0,3.326],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[1.531,-10.0,3.696],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.78,-10.0,3.923],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.0,-10.0,4.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.78,-10.0,3.923],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-1.531,-10.0,3.696],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.222,-10.0,3.326],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.828,-10.0,2.828],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-3.326,-10.0,2.222],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-3.696,-10.0,1.531],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-3.923,-10.0,0.78],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-4.0,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-3.923,-10.0,-0.78],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-3.696,-10.0,-1.531],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-3.326,-10.0,-2.222],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.828,-10.0,-2.828],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.222,-10.0,-3.326],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-1.531,-10.0,-3.696],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.78,-10.0,-3.923],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.0,-10.0,-4.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.78,-10.0,-3.923],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[1.531,-10.0,-3.696],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.222,-10.0,-3.326],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.828,-10.0,-2.828],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[3.326,-10.0,-2.222],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[3.696,-10.0,-1.531],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[3.923,-10.0,-0.78],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[5.0,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[4.938,-10.0,0.782],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[4.755,-10.0,1.545],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[4.455,-10.0,2.27],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[4.045,-10.0,2.939],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[3.536,-10.0,3.536],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.939,-10.0,4.045],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.27,-10.0,4.455],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[1.545,-10.0,4.755],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.782,-10.0,4.938],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.0,-10.0,5.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.782,-10.0,4.938],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-1.545,-10.0,4.755],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.27,-10.0,4.455],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.939,-10.0,4.045],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-3.536,-10.0,3.536],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-4.045,-10.0,2.939],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-4.455,-10.0,2.27],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-4.755,-10.0,1.545],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-4.938,-10.0,0.782],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-5.0,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-4.938,-10.0,-0.782],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-4.755,-10.0,-1.545],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-4.455,-10.0,-2.27],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-4.045,-10.0,-2.939],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-3.536,-10.0,-3.536],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.939,-10.0,-4.045],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.27,-10.0,-4.455],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-1.545,-10.0,-4.755],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.782,-10.0,-4.938],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.0,-10.0,-5.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.782,-10.0,-4.938],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[1.545,-10.0,-4.755],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.27,-10.0,-4.455],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.939,-10.0,-4.045],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[3.536,-10.0,-3.536],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[4.045,-10.0,-2.939],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[4.455,-10.0,-2.27],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[4.755,-10.0,-1.545],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[4.938,-10.0,-0.782],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[6.0,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[5.949,-10.0,0.783],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[5.796,-10.0,1.553],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[5.543,-10.0,2.296],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[5.196,-10.0,3.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[4.76,-10.0,3.653],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[4.243,-10.0,4.243],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[3.653,-10.0,4.76],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[3.0,-10.0,5.196],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.296,-10.0,5.543],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[1.553,-10.0,5.796],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.783,-10.0,5.949],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.0,-10.0,6.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.783,-10.0,5.949],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-1.553,-10.0,5.796],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.296,-10.0,5.543],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-3.0,-10.0,5.196],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-3.653,-10.0,4.76],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-4.243,-10.0,4.243],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-4.76,-10.0,3.653],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-5.196,-10.0,3.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-5.543,-10.0,2.296],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-5.796,-10.0,1.553],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-5.949,-10.0,0.783],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-6.0,-10.0,0.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-5.949,-10.0,-0.783],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-5.796,-10.0,-1.553],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-5.543,-10.0,-2.296],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-5.196,-10.0,-3.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-4.76,-10.0,-3.653],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-4.243,-10.0,-4.243],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-3.653,-10.0,-4.76],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-3.0,-10.0,-5.196],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-2.296,-10.0,-5.543],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-1.553,-10.0,-5.796],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.783,-10.0,-5.949],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[-0.0,-10.0,-6.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[0.783,-10.0,-5.949],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[1.553,-10.0,-5.796],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[2.296,-10.0,-5.543],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[3.0,-10.0,-5.196],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[3.653,-10.0,-4.76],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[4.243,-10.0,-4.243],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[4.76,-10.0,-3.653],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[5.196,-10.0,-3.0],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[5.543,-10.0,-2.296],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[5.796,-10.0,-1.553],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}
execute as @e[tag=grnx_enc_arrowstorm_turret] at @s run summon arrow ~ ~-1 ~ {Motion:[5.949,-10.0,-0.783],Rotation:[0F,-90F],damage:10.0,Life:1100,Pickup:0}

kill @n[tag=grnx_enc_arrowstorm_turret]