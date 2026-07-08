say executing check online macro
$say removing uuid: $(target)
$execute store success storage grnx:storage ench.flak.scheduler.lvl1.success byte 1 run tag @e[nbt={UUID:$(target)}] remove grnx.ench.flak.disabled