## README
start dialog by calling open dialog, my datapack would do this with a seperate right click detection on an interaction entity

the dialog only communicates with single char int trigger signals to circumvent the needed elevated rights for saving plain text strings to storage 

the tick function polls for changes to the trigger scoreboard, it calls 'internal/process' function if a score change has been detected
this function evaluates the last signal, it extracts the letter or performs the specified changes like deleting the last letter, confirming and exiting this loop or canceling and exiting this loop.
otherwise after each char evaluation it gets appended to a list/buffer joined together and then it starts the cycle again 
by displaying the dialog another time, which in turn only and always sends scoreboard updates for every possible button press.





your entry point is the open.mcfunction

hook the confirm or cancel.mcfunction in the internal subfolder for taking according actions
you can modify the inline json command if you want to change the ui dialog, for example reorder the letters to be in qwerty instead of alphabetical order