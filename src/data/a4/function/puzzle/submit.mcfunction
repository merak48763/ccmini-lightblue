# @s: the player
# origin: the interaction

# can only be solved once
execute if data storage a4:puzzle solved run return fail

# calculate submission value
  # 2^0
  execute store result score #submission a4.v \
    run data get storage a4:puzzle lanterns.2
  # 2^1
  execute store result score #incr a4.v \
    run data get storage a4:puzzle lanterns.5 2
  scoreboard players operation #submission a4.v += #incr a4.v
  # 2^2
  execute store result score #incr a4.v \
    run data get storage a4:puzzle lanterns.1 4
  scoreboard players operation #submission a4.v += #incr a4.v
  # 2^3
  execute store result score #incr a4.v \
    run data get storage a4:puzzle lanterns.4 8
  scoreboard players operation #submission a4.v += #incr a4.v
  # 2^4
  execute store result score #incr a4.v \
    run data get storage a4:puzzle lanterns.6 16
  scoreboard players operation #submission a4.v += #incr a4.v
  # 2^5
  execute store result score #incr a4.v \
    run data get storage a4:puzzle lanterns.3 32
  execute store result storage a4:op macro.puzzle_hash.value int 114.514 \
    run scoreboard players operation #submission a4.v += #incr a4.v

# hash submission value
execute store result score #submission a4.v \
  run function a4:puzzle/submit/hash with storage a4:op macro.puzzle_hash

# add context tag
tag @s add a4.ctx.submit

# check answer
execute if score #submission a4.v matches 1258072215 \
  run return run function a4:puzzle/submit/correct
function a4:puzzle/submit/wrong
