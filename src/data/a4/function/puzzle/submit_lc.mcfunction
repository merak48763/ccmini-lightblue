# can only be solved once
execute if data storage a4:puzzle solved run return fail

# check answer
execute if function a4:puzzle/submit/check_answer \
  run return run function a4:puzzle/submit/correct
function a4:puzzle/submit/wrong {source: "attacker"}
