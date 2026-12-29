# triggered by advancement
# no revoke

tellraw @s { \
  translate: "text.a4.tutorial.catbook", \
  with: [{ \
    text: "/trigger lexica", color: "yellow", underlined: true, \
    click_event: {action: "suggest_command", command: "/trigger lexica"} \
  }] \
}
