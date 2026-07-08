#Expects a macro containing w_id w_name w_px w_py w_pz from the exchange object for example
#data modify storage grnx:storage way.exchange set value {w_iter:0d,w_id:0d, w_name:"", w_px:0d, w_py:0d, w_pz:0d}
$data modify storage grnx:storage way.data append value {w_id:$(w_id), w_name:"$(w_name)", w_px:$(w_px), w_py:$(w_py), w_pz:$(w_pz)}