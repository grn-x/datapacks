# macroed, expects a {t_namespace, t_block, ...} from ench.tree.current to find the freshly dropped log item (Age:0s = dropped this tick)
# snaps to block-grid center, then calls fill/cut from that position.

$execute at @s \
    at @e[type=item, limit=1, sort=nearest, nbt={Item:{id:"$(t_namespace):$(t_block)"},Age:0s}, distance=..10] \
    align xyz positioned ~0.5 ~0.5 ~0.5 \
    run function grnx:ench/tree/fill/cut with storage grnx:storage ench.tree.current
