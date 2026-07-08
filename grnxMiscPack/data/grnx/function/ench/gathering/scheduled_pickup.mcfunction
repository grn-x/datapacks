execute positioned as @p[tag=grnx.ench.gath.schedule] as @e[distance=..10,type=item,nbt={Age:0s}] run function grnx:ench/gathering/collect_item
tag @a[tag=grnx.ench.gath.schedule] remove grnx.ench.gath.schedule

execute positioned as @p[tag=grnx.ench.gath.schedule] as @e[type=item,nbt={Age:0s},distance=..10] run say age 0
