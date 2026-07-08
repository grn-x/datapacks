#actually appends the passed char and 'recursively' continues the loop by calling its parent function

$data modify storage grnx:storage way.kb.display set value "$(display)$(join_head)"
function grnx:dialog/way/internal/join_loop
