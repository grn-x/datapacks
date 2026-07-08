# macroed, expects a {c_namespace, c_block, ...} from ench.repl.current to find the freshly dropped log item (Age:0s = dropped this tick)
# snaps to block-grid center, then calls fill/cut from that position.

#$execute at @s \
#    at @e[type=item, limit=1, sort=nearest, nbt={Item:{id:"$(c_namespace):$(c_item)"},Age:0s}, distance=..10] \
#    align xyz positioned ~0.5 ~0.5 ~0.5 \
#    run function grnx:ench/replant/cut with storage grnx:storage ench.repl.current


#$say looking for nbt={Item:{id:"$(c_namespace):$(c_item)"}
#execute as @e[nbt={Item:{id:"minecraft:torchflower"},Age:0s}] run say found torch cmd

$execute at @s \
    at @e[type=item, tag=!grnx.ench.repl.claimed, limit=1, sort=nearest, nbt={Item:{id:"$(c_namespace):$(c_item)"},Age:0s}, distance=..10] \
    align xyz positioned ~0.5 ~0.5 ~0.5 \
    run function grnx:ench/replant/cut with storage grnx:storage ench.repl.current

