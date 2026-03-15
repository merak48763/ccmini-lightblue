# apply penalty
$execute on $(source) if entity @s[gamemode=!creative, gamemode=!spectator] \
  run function a4:puzzle/apply_penalty with storage a4:puzzle
