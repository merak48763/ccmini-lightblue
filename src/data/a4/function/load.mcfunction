scoreboard objectives add a4.v dummy
scoreboard objectives add a4.roar_horn_time dummy

# init data
execute unless data storage a4:puzzle lanterns \
  run data modify storage a4:puzzle lanterns set value {1: 0b, 2: 0b, 3: 0b, 4: 0b, 5: 0b, 6: 0b}
execute unless data storage a4:puzzle penalty \
  run data modify storage a4:puzzle penalty set value 8d

# start low frequency loop
schedule function a4:puzzle/sync 1t replace
