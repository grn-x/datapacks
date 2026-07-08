# before teleporting make sure that: 
#   1. No result found yet as an early exit guard
#   2. a floor exists ~ ~-1 ~ is NOT replaceable == solid
#   3. Floor is not lethal (hopefully my list is complete?)
#   4. & 5. Foot- and head- space is clear 
#   6. Foot and head space being replaceables could be toxic, avoid that aswell
execute \
  if score grnx.way.validate.result grnx.const matches 0 \
  unless block ~ ~-1 ~ #minecraft:replaceable \
  unless block ~ ~-1 ~ #grnx:unsafe_floor \
  if block ~ ~ ~ #minecraft:replaceable \
  if block ~ ~1 ~ #minecraft:replaceable \
  unless block ~ ~ ~ #grnx:unsafe_space \
  unless block ~ ~1 ~ #grnx:unsafe_space \
  run function grnx:way/teleport/confirm_spot