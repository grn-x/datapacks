#to be execute as the player openeing the dialog, 2 in 1 function because we additionally take the way.cmp iter index of the corresponding waystone element and copy it into way.exchange for later use
#a safe version of the macroed open menu verion only executed when sneaking, or when the other dialog fails 
#this is necessary because if we accidentally add a broken block id the dialog cant render, we also lock ourselves out of all interfaces trying to render this block
#in that case we cant even change or remove this waystone and stay locked out forever D:

$data modify storage grnx:storage way.exchange set from storage grnx:storage way.data[$(iter)]

scoreboard players enable @s grnx.way.kb.trigger

#execute as @s at @s unless predicate grnx:sneaking unless function grnx:way/menu/render/menu_macro_unsafe with  run dialog show @s grnx:way/menu 
execute as @s at @s unless predicate grnx:sneaking unless function grnx:way/menu/render/menu_unsafe run dialog show @s grnx:way/menu_safe

execute as @s at @s if predicate grnx:sneaking run dialog show @s grnx:way/menu_safe