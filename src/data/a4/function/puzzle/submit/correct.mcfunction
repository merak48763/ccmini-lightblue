# mark puzzle as solved
data modify storage a4:puzzle solved set value {}
# update entity & blocks
item replace entity @e[tag=a4.submit, type=item_display, distance=...01, limit=1] contents with bedrock
function a4:puzzle/unlock_woolbox
