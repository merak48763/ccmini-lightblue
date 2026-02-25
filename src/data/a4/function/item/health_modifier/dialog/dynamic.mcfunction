$dialog show @s { \
  type: "multi_action", \
  title: {translate: "item.a4.health_modifier", color: "aqua"}, \
  pause: false, after_action: "none", \
  body: { \
    type: "plain_message", \
    contents: {translate: "text.a4.health_modifier.title", underlined: true} \
  }, \
  inputs: [ \
    { \
      type: "number_range", key: "value", \
      label: "", label_format: "text.a4.health_modifier.format", \
      start: 0, end: 100, step: 1, initial: $(initial) \
    } \
  ], \
  columns: 3, \
  actions: [ \
    {label: "1", width: 50, action: {type: "run_command", command: "trigger a4.input set 1"}}, \
    {label: "50%", width: 50, action: {type: "run_command", command: "trigger a4.input set 2"}}, \
    {label: "100%", width: 50, action: {type: "run_command", command: "trigger a4.input set 3"}}, \
    { \
      label: {translate: "gui.done"}, width: 154, \
      action: {type: "dynamic/run_command", template: "trigger a4.form_input set \u0024(value)"} \
    } \
  ], \
  exit_action: { \
    label: {translate: "gui.cancel"}, width: 154, \
    tooltip: {translate: "text.a4.health_modifier.cancel_warning"}, \
    action: {type: "run_command", command: "trigger a4.input set -1"} \
  } \
}
