
$dialog show @s {type:"minecraft:notice",title:"Select Waystone from Page",can_close_with_escape:1b,pause:0b,body:$(body),action:{label:{text:"Exit"},action:{type:"minecraft:run_command",command:"trigger grnx.way.kb.trigger set 220"}}}

#we return 1, this fucking dialog silently fails for certain blocks like air or water, because i assume they have no direct item representation. ill build a list of what i hope to be the complete collection of such troublesome blocks but because i cant be sure i wanna be able to hopefully reliably detect when this fails.
#if a value other than 1 (or non at all because this whole function silently fails) is returned we can assume that something somewhere went wrong and at least let the user know
scoreboard players set .way.storage.dialog.success grnx.const 1


#body: {type:"minecraft:item",item:{id:"minecraft:lapis_block"},show_tooltip:1b,width:16,height:16,description:{text:"  Name(-xx, yy, zz)",type:"text",color:"#00ffcc",click_event:{action:"run_command",command:"trigger grnx.way.kb.trigger set 250"},hover_event:{action:"show_text",value:{text:"Click Text to teleport"}}}}


#dialog show @s {type:"minecraft:notice",title:"Select Waystone from Page",can_close_with_escape:1b,pause:0b,body:[{type:"minecraft:item",item:{id:"minecraft:lapis_block"},show_tooltip:1b,width:16,height:16,description:{text:"  Spawn Base  (-120, 64, 340)",type:"text",color:"#00ffcc",click_event:{action:"run_command",command:"trigger grnx.way.kb.trigger set 250"},hover_event:{action:"show_text",value:{text:"Click Text to teleport"}}}}],action:{label:{text:"Back"},action:{type:"minecraft:run_command",command:"trigger grnx.way.kb.trigger set 220"}}}
