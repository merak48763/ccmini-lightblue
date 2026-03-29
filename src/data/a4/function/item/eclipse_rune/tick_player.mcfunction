execute if items entity @s weapon.offhand *[custom_data~{"a4/item_id": "eclipse_rune"}] \
  unless items entity @s armor.* * \
  run return run attribute @s attack_damage modifier add a4:eclipse_rune 0.6 add_multiplied_base
attribute @s attack_damage modifier remove a4:eclipse_rune
