data modify storage codex:archives root."a4:enchantment/fire_bane" set value { \
  title: {translate: "enchantment.a4.fire_bane", color: "#cc88ff", bold: true}, \
  button_color: 11141375, \
  details: [ \
    {translate: "enchantment.a4.fire_bane.desc.1", color: "gray"}, \
    {translate: "enchantment.a4.fire_bane.desc.2"} \
  ], \
  bullets: ["section_header", "section_last_content"], \
  context_type: "enchantment", \
  insertions: [ \
    { \
      type: "lookup", values: ["+2.5", "+5", "+7.5", "+10", "+12.5"], \
      generic: {translate: "enchantment.a4.fire_bane.generic.1"}, \
      base_style: {color: "#9999ff"} \
    } \
  ] \
}

data modify storage codex:archives root."a4:enchantment/fire_breach" set value { \
  title: {translate: "enchantment.a4.fire_breach", color: "#cc88ff", bold: true}, \
  button_color: 11141375, \
  details: [ \
    {translate: "enchantment.a4.fire_breach.desc.1", color: "gray"}, \
    {translate: "enchantment.a4.fire_breach.desc.2"} \
  ], \
  bullets: ["section_header", "section_last_content"], \
  context_type: "none" \
}

data modify storage codex:archives root."a4:enchantment/slowness_bane" set value { \
  title: {translate: "enchantment.a4.slowness_bane", color: "#cc88ff", bold: true}, \
  button_color: 11141375, \
  details: [ \
    {translate: "enchantment.a4.slowness_bane.desc.1", color: "gray"}, \
    {translate: "enchantment.a4.slowness_bane.desc.2"}, \
    {translate: "enchantment.a4.slowness_bane.desc.3"}, \
    {translate: "enchantment.a4.slowness_bane.desc.4"} \
  ], \
  bullets: ["section_header", "section_content", "section_content", "section_last_content"], \
  context_type: "none", \
  insertions: [ \
    {value: {translate: "effect.minecraft.slowness", color: "#aa6666"}}, \
    {value: {text: "+10", color: "#9999ff"}}, \
    {value: {translate: "effect.minecraft.slowness", color: "#ff9999"}}, \
    {value: {translate: "potion.withAmplifier", with: [{translate: "effect.minecraft.speed"}, {translate: "potion.potency.1"}], color: "#9999ff"}} \
  ] \
}

data modify storage codex:archives root."a4:enchantment/chaos" set value { \
  title: {translate: "enchantment.a4.chaos", color: "#cc88ff", bold: true}, \
  button_color: 11141375, \
  details: [ \
    {translate: "enchantment.a4.chaos.desc.1", color: "gray"}, \
    {translate: "enchantment.a4.chaos.desc.2"}, \
    {translate: "enchantment.a4.chaos.desc.3"}, \
    {translate: "enchantment.a4.chaos.desc.4"}, \
    {translate: "enchantment.a4.chaos.desc.5"}, \
    {translate: "enchantment.a4.chaos.desc.6"} \
  ], \
  bullets: ["section_header", "section_last_content", "indent", "indent", "indent", "indent"], \
  context_type: "enchantment", \
  insertions: [ \
    { \
      type: "lookup", values: ["00:05", "00:10", "00:15"], \
      generic: {translate: "enchantment.a4.chaos.generic.1"}, \
      base_style: {color: "#ff99ff"} \
    }, \
    {value: {translate: "effect.minecraft.slowness", color: "#ff9999"}}, \
    {value: {translate: "effect.minecraft.weakness", color: "#ff9999"}}, \
    {value: {translate: "effect.minecraft.speed", color: "#9999ff"}}, \
    {value: {translate: "effect.minecraft.strength", color: "#9999ff"}} \
  ] \
}
data modify storage codex:archives root."a4:extra/chaos_effects" set value { \
  title: {translate: "text.a4.chaos_enchant_extra_desc", color: "#ffff88"}, \
  details: [], \
  bullets: [] \
}
