execute if entity @s[gamemode=!creative, gamemode=!spectator] run return fail

setblock ~ ~ ~ barrier
execute align xyz run summon item_display ~.5 ~.5 ~.5 { \
  Tags: ["a4.pedestal"], \
  item: {id: "reinforced_deepslate"} \
}
execute align xyz run summon interaction ~.5 ~1 ~.5 { \
  height: .25, width: .5, response: 1b, Invulnerable: 1b, \
  Tags: ["a4.submit"], \
  data: { \
    "al/on_attack": {run: "execute on attacker run function a4:puzzle/submit"}, \
    "al/on_interact": {run: "execute on target run function a4:puzzle/submit"} \
  } \
}
execute align xyz run summon item_display ~.5 ~1 ~.5 { \
  Tags: ["a4.submit"], \
  item: {id: "emerald_block"}, \
  transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.5f, .5f, .5f], translation: [0f, 0f, 0f]} \
}
execute align xyz run summon text_display ~.5 ~.5 ~.5 { \
  Tags: ["a4.submit", "al.refresh"], \
  text: {translate: "text.a4.puzzle.submit"}, \
  transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [1f, 1f, 1f], translation: [0f, -.1f, .501f]}, \
  background: 0 \
}
execute align xyz run summon text_display ~.5 ~1.5 ~.5 { \
  Tags: ["a4.submit.message", "al.refresh"], \
  text: {translate: "text.a4.puzzle.penalty", with: [{text: "→", font: "a4:seven", color: "#ddffff"}, {storage: "a4:puzzle", nbt: "penalty"}]}, \
  transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [.5f, .5f, .5f], translation: [0f, 0f, 0f]} \
}
execute align xyz positioned ~.5 ~.5 ~.5 \
  as @e[tag=a4.submit, type=text_display, distance=...01, limit=1] \
  positioned 0. 0 0. \
  rotated ~45 0 \
  positioned ^ ^ ^-.5 \
  align xz \
  facing -.5 0 -.5 \
  run rotate @s ~135 0
execute align xyz positioned ~.5 ~1.5 ~.5 \
  as @e[tag=a4.submit.message, type=text_display, distance=...01, limit=1] \
  positioned 0. 0 0. \
  rotated ~45 0 \
  positioned ^ ^ ^-.5 \
  align xz \
  facing -.5 0 -.5 \
  run rotate @s ~135 0
