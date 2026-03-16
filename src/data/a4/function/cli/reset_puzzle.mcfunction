execute if entity @s[gamemode=!creative, gamemode=!spectator] run return fail

# reset puzzle data
data modify storage a4:puzzle lanterns set value {1: 0b, 2: 0b, 3: 0b, 4: 0b, 5: 0b, 6: 0b}
data modify storage a4:puzzle penalty set value 8
data remove storage a4:puzzle solved

# reset entities and blocks
item replace entity @e[tag=a4.submit, type=item_display, limit=1] contents with emerald_block
function a4:cli/seal_woolbox
function a4:puzzle/sync
