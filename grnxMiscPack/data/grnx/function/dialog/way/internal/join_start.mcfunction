#initializes the join loop: clears the current string and calls the recursive 
#loop to join all single chars inside way.kb.current together to a whole string
data modify storage grnx:storage way.kb.join_work set from storage grnx:storage way.kb.current
data modify storage grnx:storage way.kb.display set value ""
function grnx:dialog/way/internal/join_loop
