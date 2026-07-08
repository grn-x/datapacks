# Capture signal and reset trigger
execute store result score grnx.way.kb.input grnx.const run scoreboard players get @s grnx.way.kb.trigger
scoreboard players set @s grnx.way.kb.trigger 0
#somehow this needs to be done? we are not even resetting here??
scoreboard players enable @s grnx.way.kb.trigger

# Route statemachine by value; signals 1 to 27 are letters
execute if score grnx.way.kb.input grnx.const matches 1..27 run function grnx:dialog/way/internal/append
execute if score grnx.way.kb.input grnx.const matches 50..61 run function grnx:dialog/way/internal/append

execute if score grnx.way.kb.input grnx.const matches 98 run function grnx:dialog/way/internal/backspace
execute if score grnx.way.kb.input grnx.const matches 99 run function grnx:dialog/way/internal/confirm
execute if score grnx.way.kb.input grnx.const matches 100 run function grnx:dialog/way/internal/cancel



#external functionality not for the keyboard but for the dialogs and menus, just using the same scoreboard for convenience and performance purposes
execute if score grnx.way.kb.input grnx.const matches 200 run function grnx:way/menu/exit
execute if score grnx.way.kb.input grnx.const matches 204 run function grnx:way/menu/reload_icon_menu
execute if score grnx.way.kb.input grnx.const matches 205 run function grnx:way/menu/configure
execute if score grnx.way.kb.input grnx.const matches 210 run function grnx:way/menu/delete
execute if score grnx.way.kb.input grnx.const matches 215 run function grnx:way/menu/render/list
#before the menu was personalized showing each waystones data we could simply call the universal dialog
#since that isnt the case anymore weed need to re trace the waystone and then extract the matching dataset and display
#to avoid this we simply exit
#execute if score grnx.way.kb.input grnx.const matches 220 run function grnx:way/menu/return_to_menu
execute if score grnx.way.kb.input grnx.const matches 220 run function grnx:way/menu/exit


#execute if score grnx.way.kb.input grnx.const matches 225 run function grnx:way/menu/page_prev
#execute if score grnx.way.kb.input grnx.const matches 226 run function grnx:way/menu/page_prev_disabled

#execute if score grnx.way.kb.input grnx.const matches 230 run function grnx:way/menu/page_nxt
#execute if score grnx.way.kb.input grnx.const matches 231 run function grnx:way/menu/page_nxt_disabled

#execute if score grnx.way.kb.input grnx.const matches 250.. run playsound minecraft:block.lever.click master @s

execute if score grnx.way.kb.input grnx.const matches 250.. run function grnx:way/menu/select_item
