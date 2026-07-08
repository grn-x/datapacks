#expects way.cmp to be filled with meaningful data, we need the iterator the refs and possibly the uuid:
# {ref_x:0d, ref_y:0d, ref_z:0d, idx_x: 0d, idx_y:0d, idx_z:0d, uuid:{}, callback:"", iter:0d}

#reset the iterator first: 
data modify storage grnx:storage way.cmp.iter set value 0

return run function grnx:way/block/compare/recurse