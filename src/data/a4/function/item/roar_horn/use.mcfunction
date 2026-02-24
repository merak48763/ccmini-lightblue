advancement revoke @s only a4:toot_roar_horn

# bug: cannot trigger again without releasing use key once
# wont fix
execute store result score #dt a4.v run time query gametime
scoreboard players operation #dt a4.v -= @s a4.roar_horn_time
execute store result score @s a4.roar_horn_time run time query gametime
execute if score #dt a4.v matches 1 run return fail

effect give @e[type=!#a4:object_entity, distance=..12] wither 7 2
