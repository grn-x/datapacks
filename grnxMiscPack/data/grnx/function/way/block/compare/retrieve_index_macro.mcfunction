#expects grnx:storage way.cmp to be passed in order to use the iter value from that and save corresponding xyz values to the exchange registers
$data modify storage grnx:storage way.cmp.idx_x set from storage grnx:storage way.data[$(iter)].w_px
$data modify storage grnx:storage way.cmp.idx_y set from storage grnx:storage way.data[$(iter)].w_py
$data modify storage grnx:storage way.cmp.idx_z set from storage grnx:storage way.data[$(iter)].w_pz