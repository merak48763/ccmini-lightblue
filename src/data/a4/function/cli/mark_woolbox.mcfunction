execute if entity @s[gamemode=!creative, gamemode=!spectator] run return fail

kill a04-0-0-0-1
execute at @n[tag=al.woolbox, type=item_display, distance=..10] align xyz \
  run summon marker ~.5 ~.5 ~.5 {UUID: [I; 2564,0,0,1], Tags: ["a4.woolbox"]}
