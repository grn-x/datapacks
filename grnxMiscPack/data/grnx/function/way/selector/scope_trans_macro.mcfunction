#expects a storage like way.register with scope_trans_fun_ref and scope_trans_uuid
#switch and execute a method under a different entity with given uuid and provided function
$execute as @e[nbt:{UUID:$$(scope_trans_uuid)}] at @s run function $(scope_trans_fun_ref)