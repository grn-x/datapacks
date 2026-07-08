# load function
say grnxMiscPack loaded

# raycast
scoreboard objectives add grnx.raycast.raycast dummy
scoreboard objectives add grnx.raycast.useStick minecraft.used:minecraft.carrot_on_a_stick

# ench/tree
scoreboard objectives add grnx.ench.tree.mined.oak minecraft.mined:minecraft.oak_log
scoreboard objectives add grnx.ench.tree.mined.birch minecraft.mined:minecraft.birch_log
scoreboard objectives add grnx.ench.tree.mined.spruce minecraft.mined:minecraft.spruce_log
scoreboard objectives add grnx.ench.tree.mined.jungle minecraft.mined:minecraft.jungle_log
scoreboard objectives add grnx.ench.tree.mined.pale_oak minecraft.mined:minecraft.pale_oak_log
scoreboard objectives add grnx.ench.tree.mined.dark_oak minecraft.mined:minecraft.dark_oak_log
scoreboard objectives add grnx.ench.tree.mined.mangrove minecraft.mined:minecraft.mangrove_log
scoreboard objectives add grnx.ench.tree.mined.cherry minecraft.mined:minecraft.cherry_log
scoreboard objectives add grnx.ench.tree.mined.acacia minecraft.mined:minecraft.acacia_log
scoreboard objectives add grnx.ench.tree.mined.warped minecraft.mined:minecraft.warped_stem
scoreboard objectives add grnx.ench.tree.mined.crimson minecraft.mined:minecraft.crimson_stem

# ench/repl
scoreboard objectives add grnx.ench.repl.mined.wheat minecraft.mined:minecraft.wheat
scoreboard objectives add grnx.ench.repl.mined.carrots minecraft.mined:minecraft.carrots
scoreboard objectives add grnx.ench.repl.mined.potatoes minecraft.mined:minecraft.potatoes
scoreboard objectives add grnx.ench.repl.mined.beetroots minecraft.mined:minecraft.beetroots
#fuck why is the block called beetroots but the item beetroot; fuck you now i gotta implement 10 new values just because of this fucking edgecase
scoreboard objectives add grnx.ench.repl.mined.nether_wart minecraft.mined:minecraft.nether_wart

scoreboard objectives add grnx.ench.repl.mined.torchflower_crop minecraft.mined:minecraft.torchflower_crop
scoreboard objectives add grnx.ench.repl.mined.pitcher_crop minecraft.mined:minecraft.pitcher_crop

scoreboard objectives add grnx.ench.repl.mined.torchflower minecraft.mined:minecraft.torchflower
scoreboard objectives add grnx.ench.repl.mined.pitcher_plant minecraft.mined:minecraft.pitcher_plant


scoreboard players set grnx.ench.repl.iterator grnx.const 0

scoreboard players set grnx.ench.repl.consumed grnx.const 0

scoreboard players set grnx.ench.repl.roll.max_age grnx.const 0
scoreboard players set grnx.ench.repl.roll.five grnx.const 5

scoreboard players set grnx.ench.repl.roll.ceiling grnx.const 0

scoreboard players set grnx.ench.repl.enchantment_lvl grnx.const 0



# Shared register bank
scoreboard objectives add grnx.const dummy

#
scoreboard players set grnx.ench.tree.iterator grnx.const 0
scoreboard players set grnx.ench.tree.max grnx.const 10

scoreboard players set grnx.ench.tree.damage grnx.const 0
scoreboard players set grnx.ench.tree.valid grnx.const 0
scoreboard players set grnx.ench.tree.sides grnx.const 0
scoreboard players set grnx.ench.tree.pos_x grnx.const 0
scoreboard players set grnx.ench.tree.neg_x grnx.const 0
scoreboard players set grnx.ench.tree.pos_z grnx.const 0
scoreboard players set grnx.ench.tree.neg_z grnx.const 0
scoreboard players set grnx.ench.tree.pos_y grnx.const 0
scoreboard players set grnx.ench.tree.iteration grnx.const 0
scoreboard players set grnx.ench.tree.branch grnx.const 0
scoreboard players set grnx.ench.tree.stem grnx.const 0
scoreboard players set grnx.ench.tree.nether grnx.const 0
scoreboard players set grnx.ench.tree.max_branch grnx.const 0
scoreboard players set grnx.ench.tree.diagonal_up grnx.const 0
scoreboard players set grnx.ench.tree.diagonal_side grnx.const 0

#used for not only timber (but also unbreaking, do i really want this?)
scoreboard players set grnx.ench.tree.enchantment_lvl grnx.const 0


#used in check_durability unbreaking arithmetics
scoreboard players set grnx.ench.tree.unbreaking_lvl grnx.const 0
scoreboard players set grnx.ench.tree.divisor grnx.const 0
scoreboard players set grnx.ench.tree.two grnx.const 0
scoreboard players set grnx.ench.tree.two_divisor grnx.const 0
scoreboard players set grnx.ench.tree.cost grnx.const 0
scoreboard players set grnx.ench.tree.has_explicit_max grnx.const 0
scoreboard players set grnx.ench.tree.axe_found grnx.const 0
scoreboard players set grnx.ench.tree.max_damage grnx.const 0
scoreboard players set grnx.ench.tree.item_damage grnx.const 0
scoreboard players set grnx.ench.tree.remaining grnx.const 0

data modify storage grnx:storage ench.tree.axes set value {}
data modify storage grnx:storage ench.tree.axes."minecraft:netherite_axe" set value 2031
data modify storage grnx:storage ench.tree.axes."minecraft:diamond_axe" set value 1561
data modify storage grnx:storage ench.tree.axes."minecraft:golden_axe" set value 32
data modify storage grnx:storage ench.tree.axes."minecraft:iron_axe" set value 250
data modify storage grnx:storage ench.tree.axes."minecraft:stone_axe" set value 131
data modify storage grnx:storage ench.tree.axes."minecraft:wooden_axe" set value 59
data modify storage grnx:storage ench.tree.axes."minecraft:copper_axe" set value 190


# TODO: settings
# Superficial/user-facing settings live here, NOT in scoreboards.
# Read anywhere with e.g.:  execute if data storage grnx:storage ench.tree.settings{break_leaves:1b} run ...
# Only initialize once, so a /reload doesn't clobber whatever the player picked.
execute unless data storage grnx:storage ench.tree.settings run data modify storage grnx:storage ench.tree.settings set value {break_leaves:1b, log_animation:1b, leaf_animation:1b, debug:0b}


# tree registry
# Fields: t_namespace, t_block, t_score, t_id,
#         t_animation_block, t_leaves, t_sapling (for replanting, see tree/replant),
#         t_diagonal_up (1=yes), t_diagonal_side (1=yes),
#         t_stem (1=2x2 trunk), t_nether (1=fungus tree), t_max_branch
data modify storage grnx:storage ench.tree.main set value [ \
  {t_namespace:"minecraft", t_block:"oak_log",      t_score:"grnx.ench.tree.mined.oak",      t_id:0,  t_animation_block:"oak_wood",       t_leaves:"oak_leaves",       t_sapling:"oak_sapling",       t_diagonal_up:1, t_diagonal_side:1, t_stem:0, t_nether:0, t_max_branch:3}, \
  {t_namespace:"minecraft", t_block:"birch_log",    t_score:"grnx.ench.tree.mined.birch",    t_id:1,  t_animation_block:"birch_log",       t_leaves:"birch_leaves",     t_sapling:"birch_sapling",     t_diagonal_up:0, t_diagonal_side:0, t_stem:0, t_nether:0, t_max_branch:0}, \
  {t_namespace:"minecraft", t_block:"spruce_log",   t_score:"grnx.ench.tree.mined.spruce",   t_id:2,  t_animation_block:"spruce_log",      t_leaves:"spruce_leaves",    t_sapling:"spruce_sapling",    t_diagonal_up:1, t_diagonal_side:0, t_stem:1, t_nether:0, t_max_branch:0}, \
  {t_namespace:"minecraft", t_block:"jungle_log",   t_score:"grnx.ench.tree.mined.jungle",   t_id:3,  t_animation_block:"jungle_wood",     t_leaves:"jungle_leaves",    t_sapling:"jungle_sapling",    t_diagonal_up:1, t_diagonal_side:1, t_stem:1, t_nether:0, t_max_branch:2}, \
  {t_namespace:"minecraft", t_block:"pale_oak_log", t_score:"grnx.ench.tree.mined.pale_oak", t_id:4,  t_animation_block:"pale_oak_wood",   t_leaves:"pale_oak_leaves",  t_sapling:"pale_oak_sapling",  t_diagonal_up:1, t_diagonal_side:1, t_stem:1, t_nether:0, t_max_branch:0}, \
  {t_namespace:"minecraft", t_block:"dark_oak_log", t_score:"grnx.ench.tree.mined.dark_oak", t_id:5,  t_animation_block:"dark_oak_wood",   t_leaves:"dark_oak_leaves",  t_sapling:"dark_oak_sapling",  t_diagonal_up:1, t_diagonal_side:1, t_stem:1, t_nether:0, t_max_branch:3}, \
  {t_namespace:"minecraft", t_block:"mangrove_log", t_score:"grnx.ench.tree.mined.mangrove", t_id:6,  t_animation_block:"mangrove_wood",   t_leaves:"mangrove_leaves",  t_sapling:"mangrove_propagule",t_diagonal_up:1, t_diagonal_side:1, t_stem:0, t_nether:0, t_max_branch:0}, \
  {t_namespace:"minecraft", t_block:"cherry_log",   t_score:"grnx.ench.tree.mined.cherry",   t_id:7,  t_animation_block:"cherry_wood",     t_leaves:"cherry_leaves",    t_sapling:"cherry_sapling",    t_diagonal_up:0, t_diagonal_side:0, t_stem:0, t_nether:0, t_max_branch:4}, \
  {t_namespace:"minecraft", t_block:"acacia_log",   t_score:"grnx.ench.tree.mined.acacia",   t_id:8,  t_animation_block:"acacia_wood",     t_leaves:"acacia_leaves",    t_sapling:"acacia_sapling",    t_diagonal_up:1, t_diagonal_side:0, t_stem:0, t_nether:0, t_max_branch:0}, \
  {t_namespace:"minecraft", t_block:"warped_stem",  t_score:"grnx.ench.tree.mined.warped",   t_id:9,  t_animation_block:"warped_hyphae",   t_leaves:"warped_wart_block",t_sapling:"warped_fungus",     t_diagonal_up:1, t_diagonal_side:1, t_stem:0, t_nether:1, t_max_branch:0}, \
  {t_namespace:"minecraft", t_block:"crimson_stem", t_score:"grnx.ench.tree.mined.crimson",  t_id:10, t_animation_block:"crimson_hyphae",  t_leaves:"nether_wart_block",t_sapling:"crimson_fungus",    t_diagonal_up:1, t_diagonal_side:1, t_stem:0, t_nether:1, t_max_branch:0}  \
]
## needs a second macro call because t_score is now only known inside ench.tree.iter
##function grnx:ench/tree/detect_check_macro with storage grnx:storage ench.tree.iter 


data modify storage grnx:storage ench.repl.main set value [ \
  {c_namespace:"minecraft", c_block:"wheat",           c_score:"grnx.ench.repl.mined.wheat",       c_id:0, c_item:"wheat_seeds",      c_produce:"wheat",   c_max_age:7, c_soil:"farmland"}, \
  {c_namespace:"minecraft", c_block:"carrots",         c_score:"grnx.ench.repl.mined.carrots",     c_id:1, c_item:"carrot",           c_produce:"carrot",  c_max_age:7, c_soil:"farmland"}, \
  {c_namespace:"minecraft", c_block:"potatoes",        c_score:"grnx.ench.repl.mined.potatoes",    c_id:2, c_item:"potato",           c_produce:"poisonous_potato",  c_max_age:7, c_soil:"farmland"}, \
  {c_namespace:"minecraft", c_block:"beetroots",       c_score:"grnx.ench.repl.mined.beetroots",   c_id:3, c_item:"beetroot_seeds",   c_produce:"beetroot",  c_max_age:3, c_soil:"farmland"}, \
  {c_namespace:"minecraft", c_block:"nether_wart",     c_score:"grnx.ench.repl.mined.nether_wart", c_id:4, c_item:"nether_wart",      c_produce:"nether_wart",  c_max_age:3, c_soil:"soul_sand"}, \
  {c_namespace:"minecraft", c_block:"torchflower_crop",c_score:"grnx.ench.repl.mined.torchflower_crop",  c_id:5, c_item:"torchflower_seeds", c_produce:"torchflower_seeds", c_max_age:3, c_soil:"farmland"}, \
  {c_namespace:"minecraft", c_block:"pitcher_crop",    c_score:"grnx.ench.repl.mined.pitcher_crop",      c_id:6, c_item:"pitcher_pod",      c_produce:"pitcher_pod",  c_max_age:3, c_soil:"farmland"}, \
\
  {c_namespace:"minecraft", c_block:"torchflower",c_score:"grnx.ench.repl.mined.torchflower",  c_id:7, c_item:"torchflower",    c_produce:"torchflower",  c_max_age:3, c_soil:"farmland"}, \
  {c_namespace:"minecraft", c_block:"pitcher_plant",    c_score:"grnx.ench.repl.mined.pitcher_plant",      c_id:8, c_item:"pitcher_plant",      c_produce:"pitcher_plant", c_max_age:3, c_soil:"farmland"} \
]
#barrier in the last two entries to make the replanting in cut.mcfunction always fail! we just want to collect

data modify storage grnx:storage ench.repl.meta set value {c_iterator:0, c_selected_id:-1, c_max_val:9} 
#i hope 9 is correct
data modify storage grnx:storage ench.repl.current set value {c_namespace:"", c_block:"", c_score:"", c_id:-1, c_item:"", c_max_age:0, c_soil:"", c_result_age:0, c_roll_ceiling:0}

data modify storage grnx:storage ench.repl.iter set value {}




# Detection loop
data modify storage grnx:storage ench.tree.meta set value {t_iterator:0, t_selected_id:-1, t_max_val:10}
data modify storage grnx:storage ench.tree.current set value {t_namespace:"", t_block:"", t_score:"", t_id:-1}
data modify storage grnx:storage ench.tree.work set value {block:"", animation_block:"", leaves:"", px:0, py:0,pz:0, item_damage:0, gathering_ench:0b}
# waystone
#datastorage



# Storage layout under grnx:storage way.kb (if i didnt change enough stuff in the meantime)
#   current == list of single-char strings ["h","e","l","l","o"]
#   display == flat string rebuilt each render, used as macro arg for dialog title
#   join_work == list for the join loop, discarded after each render
#   join_head == scratch single char, discarded after join
#data modify storage grnx:storage way.kb set value {current:[],display:"",join_work:[],join_head:""}
#input_index also exists

#used as buffer and stack for the keyboard functionality and as lock and mutex object for safe 
data modify storage grnx:storage way.kb set value {current:[],display:"",join_work:[],join_head:"",lock:0b,lock_uuid:[],lock_uuid_check:0b,uuid_online_check:0b}


#used for identifying the calle of an interaction and defering to the correct function
data modify storage grnx:storage way.register set value {func:"", UUID:"", raycast_fun_ref:"", scope_trans_fun_ref:"", scope_trans_uuid:""}
#remove use data tag on interaction entity 




#this would fatally overwrite way.data!
#no floats because when aligning block that isnt


#at every waystone reload/spawn 
function grnx:way/validate_entities




# see the way kb trigger process loop for exact character / action mappings
scoreboard objectives add grnx.way.kb.trigger trigger

# Stored under grnx.const 
scoreboard players set grnx.way.kb.input grnx.const 0




data modify storage grnx:storage way.pagination set value {}
data modify storage grnx:storage way.pagination.dialog set value {page_curr:0d, page_max:0d, entry_item_0:"", entry_item_1:"", entry_item_2:"", entry_item_3:"", entry_item_4:"",entry_item_5:"", nxt_tooltip:"", nxt_color:"", nxt_trigger:0d, prev_tooltip:"",prev_color:"", prev_trigger:0d}





#obvious initializer + avoid my error of resetting to an object with {} and causing issues in development
execute unless data storage grnx:storage way.data[0] run data modify storage grnx:storage way.data set value []
#TODO! test if this truly does not overwrite clean data

execute unless data storage grnx:storage way.data_backup[0] run data modify storage grnx:storage way.data_backup set value []


#w_iter is the iterator value at the current index, so simply in increasing order; TODO think of this when removing elements!
#w_id is the uuid objects of the iteraction at this exact location
#name and the 3 position components are self explanatory
#data modify storage grnx:storage way.data set value [{w_iter:0d,w_id:0d, w_name:"placeholder", w_px:0d, w_py:0d, w_pz:0d}] 
#data modify storage grnx:storage way.exchange set value {w_iter:0d,w_id:0d, w_name:"", w_px:0d, w_py:0d, w_pz:0d}
data modify storage grnx:storage way.exchange set value {w_iter:0, w_trigger:250, w_id:0, w_block:"", w_name:"", w_px:0d, w_py:0d, w_pz:0d, w_dimension:"minecraft:overworld"}

#we store the targeted teleport location but also save the origin location to teleport back in case the area is obstructed
#teleporting first sadly seems inevitable since the chunks need to be loaded
#the o_r are the rounded origin doubles
data modify storage grnx:storage way.teleport set value {iter:0, t_name:"", t_x:0d, t_y:0d, t_z:0d, safe_x:0d, safe_y:0d, safe_z:0d, o_x:0d, o_y:0d, o_z:0d, o_r_x:0, o_r_y:0, o_r_z:0, dimension:""}
scoreboard players set .temp.toint grnx.const 0

data modify storage grnx:storage way.listbuilder set value {iterator:0d, body:[]}
#way.listbuilder.body way.listbuilder.iterator, way.listbuilder.element
scoreboard players set .way.storage.iterator grnx.const 0
scoreboard players set .way.storage.max grnx.const 0

#acts as a return value for macroed functions where execute if doesnt pair with run function with
scoreboard players set .way.storage.dialog.success grnx.const -1

#used to load blocks far away. because minecraft is non blocking in nature we cant just await the function but have to let it call us back after the chunk has been loaded
#px and pz are the single block coordinates, ptx and ptz are optional, if both are also present they directly define an area
data modify storage grnx:storage forceload.exchange set value {px:0d, pz:0d, ptx:0d, ptz:0d, callback:"",waystone:1b}
#explicitly remove because we check for these values to determine wheather to load an area or just a pos
data remove storage grnx:storage forceload.exchange.ptx
data remove storage grnx:storage forceload.exchange.ptz
#im lazy, inside the modularized forceload functions we already have access to the raw scoreboard position data
#this flag makes use of that; we in and decrease slightly to ensure that everything works even if the waystone spawns at a chunkborder
data remove storage grnx:storage forceload.exchange.waystone



#for the compare sub functions: 
data modify storage grnx:storage way.cmp set value {ref_x:0d, ref_y:0d, ref_z:0d, idx_x: 0d, idx_y:0d, idx_z:0d, uuid:{}, callback:"", iter:0, trigger:250}

scoreboard players set .way.cmp.refx grnx.const 0
scoreboard players set .way.cmp.refy grnx.const 0
scoreboard players set .way.cmp.refz grnx.const 0

scoreboard players set .way.cmp.idxx grnx.const 0
scoreboard players set .way.cmp.idxy grnx.const 0
scoreboard players set .way.cmp.idxz grnx.const 0


scoreboard players set .way.returnreg grnx.const 0


scoreboard objectives add grnx.ench.flak.cooldown dummy
scoreboard players set grnx.ench.flak.enchantment_lvl grnx.const 0
scoreboard players set grnx.ench.resi.enchantment_lvl grnx.const 0


#/data merge entity @n[type=item] {Item:{components:{"minecraft:unbreakable":{}}}}
#//data modify block -296 67 203 Items[1].components."minecraft:stored_enchantments" set from block -296 67 203 Items[0].components."minecraft:enchantments"