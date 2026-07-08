#to be called with forceload.exchange, unfortunately we cant macro schedule ourselves so we need the intermediate
$execute in $(dimension) if loaded $(px) 64 $(pz) run return run function grnx:forceload/private/callback_macro with storage grnx:storage forceload.exchange

#it seems the block hasnt been loaded if we havent returned through the last function: "recurse" delayed by scheduling macro supplying parent function:
schedule function grnx:forceload/private/check_scheduler_intermediate 10t