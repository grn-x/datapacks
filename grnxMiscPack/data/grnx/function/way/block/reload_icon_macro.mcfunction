#called by reload_icon with a storage containing an iter value representing the id of the corresponding storage element
#this method expects the way.exchange.w_block to be filled with the block id to replace the old element with:

$data modify storage grnx:storage way.data[$(iter)].w_block set from storage grnx:storage way.exchange.w_block