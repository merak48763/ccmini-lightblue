execute if score @s a4.input matches -1 \
  run return run function a4:dialog/close
execute if score @s a4.form_input matches 0.. \
  run return run function a4:dialog/handle_form_input
execute unless score @s a4.input matches 1.. run return 1

execute store result storage a4:op macro."dialog/handle_input/load_command".id int 1 \
  run scoreboard players get @s a4.active_dialog
execute store result storage a4:op macro."dialog/handle_input/load_command".input int 1 \
  run scoreboard players get @s a4.input
function a4:dialog/handle_input/load_command with storage a4:op macro."dialog/handle_input/load_command"
function a4:dialog/handle_input/eval with storage a4:op

scoreboard players set @s a4.input 0
