# tags a newly summoned marker as grnx.ench.tree.log and increments the damage counter
# return 1 for some function chaining, see the respective callers

scoreboard players add grnx.ench.tree.damage grnx.const 1
data merge entity @s {CustomName:"grnx.Name.Marker.Timber", Tags:["grnx.ench.tree.log"]}
return 1
