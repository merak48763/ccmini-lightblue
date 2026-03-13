execute if predicate a4:has_absorption/lv1 \
  run return run function a4:item/aoe_armor/deal_damage {amount: 10}
execute if predicate a4:has_absorption/lv2 \
  run return run function a4:item/aoe_armor/deal_damage {amount: 20}
execute if predicate a4:has_absorption/lv3 \
  run return run function a4:item/aoe_armor/deal_damage {amount: 30}
execute if predicate a4:has_absorption/lv4 \
  run return run function a4:item/aoe_armor/deal_damage {amount: 40}
function a4:item/aoe_armor/deal_damage {amount: 50}
