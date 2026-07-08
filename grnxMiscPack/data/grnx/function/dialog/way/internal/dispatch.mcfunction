# this function gets called if the returned signal is a char so 
# -tick polling in scoreboard -> append.mcfunction -> dispatch.mcfunction

#resolve the signal to its corresponding char and append it to the buffer in grnx:storage way.kb.current
$function grnx:dialog/way/chars/$(input_index)

#initializes the join loop: clears the current string and calls the recursive 
#loop to join all single chars inside way.kb.current together to a whole string
function grnx:dialog/way/internal/join_start

# expects a storage containing 'display'
# the macro-ed dialog render function displays the current state of the text input
function grnx:dialog/way/internal/render with storage grnx:storage way.kb

#this every button inside this ui will trigger a scoreboard change which will be observed by the polling call in the tick function
#this will repeat the cycle, entering at 'internal/process' again