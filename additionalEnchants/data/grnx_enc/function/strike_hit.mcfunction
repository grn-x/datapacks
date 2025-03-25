say hit
#summon arrow ~ ~10 ~ {Motion:[0.0,-20.0,0.0],Pickup:0,Life:5999}
#summon arrow ~ ~10 ~ {Motion:[0.0,-40.0,0.0], Rotation:[0.0F,90.0F],Pickup:0,Life:5999}
#summon arrow ~ ~10 ~ {Motion:[0.0,-10.0,0.0],damage:10.0,Pickup:0,Life:5999}
#say arrowspread
execute as @a at @s run function grnx_enc:strike_arrowstorm

