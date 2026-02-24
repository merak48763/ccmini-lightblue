execute if items entity @s weapon.mainhand *[consumable, custom_data~{"a4/infinite": 1b}] \
  run function a4:player/component_toggle/toggle {hand: "mainhand"}
execute if items entity @s weapon.offhand *[consumable, custom_data~{"a4/infinite": 1b}] \
  run function a4:player/component_toggle/toggle {hand: "offhand"}
advancement revoke @s only a4:consume_infinite_item
