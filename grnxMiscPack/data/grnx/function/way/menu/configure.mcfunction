#gets called if an exit button was pressed on the menu dialog causing the lock to be freed
execute if function grnx:dialog/way/check_acquire_lock run function grnx:dialog/way/release_lock

tellraw @s {"text":"[Waystone] This functionality is not yet implemented ;D","color":"gray"}


scoreboard players set @s grnx.way.kb.trigger 0
#somehow this already seems to be enough to reset
