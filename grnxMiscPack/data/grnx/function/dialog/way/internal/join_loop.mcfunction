# return if list is empty
execute unless data storage grnx:storage way.kb.join_work[0] run return 0
#return fail? TODO

# read in first element
data modify storage grnx:storage way.kb.join_head set from storage grnx:storage way.kb.join_work[0]
data remove storage grnx:storage way.kb.join_work[0]

# append head to confirmed string via macro
function grnx:dialog/way/internal/join_append with storage grnx:storage way.kb
