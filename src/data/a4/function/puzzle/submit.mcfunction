execute store result score #submission a4.v \
  run data get storage a4:puzzle lanterns.2

execute store result score #incr a4.v \
  run data get storage a4:puzzle lanterns.5 2
scoreboard players operation #submission a4.v += #incr a4.v

execute store result score #incr a4.v \
  run data get storage a4:puzzle lanterns.1 4
scoreboard players operation #submission a4.v += #incr a4.v

execute store result score #incr a4.v \
  run data get storage a4:puzzle lanterns.4 8
scoreboard players operation #submission a4.v += #incr a4.v

execute store result score #incr a4.v \
  run data get storage a4:puzzle lanterns.6 16
scoreboard players operation #submission a4.v += #incr a4.v

execute store result score #incr a4.v \
  run data get storage a4:puzzle lanterns.3 32
scoreboard players operation #submission a4.v += #incr a4.v

execute if score #submission a4.v matches 51 \
  run return run function a4:puzzle/submit/correct
function a4:puzzle/submit/wrong
