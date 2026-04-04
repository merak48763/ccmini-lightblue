execute if entity @s[gamemode=!creative, gamemode=!spectator] run return fail

execute align xyz run summon mannequin ~.5 ~ ~.5 { \
  immovable: 1b, Invulnerable: 1b, \
  Tags: ["a4.trader"], \
  profile: {texture: "a4:entity/player/slim/npc_1"}, \
  Passengers: [ \
    { \
      id: "interaction", \
      height: .66, width: 0, Invulnerable: 1b, \
      Tags: ["a4.padding"], \
      Passengers: [{ \
        id: "text_display", \
        Tags: ["a4.nametag", "al.refresh"], \
        text: {translate: "entity.a4.trader"}, \
        transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [1f, 1f, 1f], translation: [0f, -.12f, 0f]}, \
        billboard: "center", view_range: 0.1 \
      }] \
    }, \
    { \
      id: "interaction", \
      height: .4, width: 0, Invulnerable: 1b, \
      Tags: ["a4.padding"], \
      Passengers: [{ \
        id: "text_display", \
        Tags: ["a4.nametag", "al.refresh"], \
        text: {translate: "entity.minecraft.mannequin.label"}, \
        transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], scale: [1f, 1f, 1f], translation: [0f, -.12f, 0f]}, \
        billboard: "center", view_range: 0.1 \
      }] \
    }, \
    { \
      id: "interaction", \
      height: -1.8, width: 0, Invulnerable: 1b, \
      Tags: ["a4.padding"], \
      Passengers: [{ \
        id: "wandering_trader", \
        Invulnerable: 1b, NoAI: 1b, Silent: 1b, DespawnDelay: -1, \
        Tags: ["a4.trader"], \
        CustomName: {translate: "entity.a4.trader"}, \
        attributes: [ \
          {id: "scale", base: 1.05} \
        ], \
        active_effects: [ \
          {id: "invisibility", duration: -1, show_particles: 0b} \
        ], \
        Offers: {Recipes: [ \
          { \
            buy: {id: "emerald", count: 1}, \
            sell: {id: "scaffolding", count: 16}, \
            maxUses: 2147483647, \
            rewardExp: 0b \
          }, \
          { \
            buy: {id: "emerald", count: 3}, \
            sell: {id: "splash_potion", components: {lore: [{translate: "text.a4.stack_size", with: ["16"], color: "gray", italic: false}], max_stack_size: 16, potion_contents: "healing"}}, \
            maxUses: 2147483647, \
            rewardExp: 0b \
          }, \
          { \
            buy: {id: "emerald", count: 3}, \
            sell: {id: "enchanted_book", "components": {stored_enchantments: {"a4:fire_bane": 1}}}, \
            maxUses: 2147483647, \
            rewardExp: 0b \
          }, \
          { \
            buy: {id: "emerald", count: 16}, \
            sell: {id: "enchanted_book", components: {stored_enchantments: {"a4:fire_bane": 3}}}, \
            maxUses: 2147483647, \
            rewardExp: 0b \
          } \
        ]}, \
        Passengers: [{ \
          id: "text_display", \
          Tags: ["a4.nametag"] \
        }] \
      }] \
    } \
  ] \
}
