execute if entity @s[gamemode=!creative, gamemode=!spectator] run return fail

# Basic Zombie
# Delay: 2:00
# Count: 2
give @s spawner[custom_name="Zombie (Tuff)", block_entity_data={ \
  id: "mob_spawner", Delay: 0, \
  MinSpawnDelay: 2400, MaxSpawnDelay: 2400, \
  SpawnRange: 1, SpawnCount: 2, MaxNearbyEntities: 6, RequiredPlayerRange: 12, \
  SpawnData: { \
    entity: { \
      id: "zombie", Team: "a4.mob", \
      attributes: [ \
        {id: "max_health", base: 14} \
      ], \
      Health: 14, \
      equipment: { \
        body: {id: "cod", components: {enchantments: {binding_curse: 1, vanishing_curse: 1, "a4:zzz/mob/common": 1}}}, \
        head: {id: "tuff"}, \
        chest: {id: "leather_chestplate", components: {dyed_color: 7567221, trim: {pattern: "spire", material: "resin"}}} \
      }, \
      drop_chances: {head: 0, chest: 0}, \
      DeathLootTable: "a4:loots/mob/zombie" \
    }, \
    custom_spawn_rules: {block_light_limit: [0, 9]}, \
    equipment: {loot_table: "a4:mob_upgrade/melee_weapon", slot_drop_chances: 0} \
  } \
}]
give @s spawner[custom_name="Zombie (Mud)", block_entity_data={ \
  id: "mob_spawner", Delay: 0, \
  MinSpawnDelay: 2400, MaxSpawnDelay: 2400, \
  SpawnRange: 1, SpawnCount: 2, MaxNearbyEntities: 6, RequiredPlayerRange: 12, \
  SpawnData: { \
    entity: { \
      id: "zombie", Team: "a4.mob", \
      attributes: [ \
        {id: "max_health", base: 14} \
      ], \
      Health: 14, \
      equipment: { \
        body: {id: "cod", components: {enchantments: {binding_curse: 1, vanishing_curse: 1, "a4:zzz/mob/common": 1}}}, \
        head: {id: "packed_mud"}, \
        chest: {id: "leather_chestplate", components: {dyed_color: 12479015, trim: {pattern: "spire", material: "resin"}}} \
      }, \
      drop_chances: {head: 0, chest: 0}, \
      DeathLootTable: "a4:loots/mob/zombie" \
    }, \
    custom_spawn_rules: {block_light_limit: [0, 9]}, \
    equipment: {loot_table: "a4:mob_upgrade/melee_weapon", slot_drop_chances: 0} \
  } \
}]

# Speared Zombie
# Delay: 2:30
# Count: 1
give @s spawner[custom_name="Speared Zombie", block_entity_data={ \
  id: "mob_spawner", Delay: 0, \
  MinSpawnDelay: 3000, MaxSpawnDelay: 3000, \
  SpawnRange: 1, SpawnCount: 1, MaxNearbyEntities: 6, RequiredPlayerRange: 12, \
  SpawnData: { \
    entity: { \
      id: "zombie", Team: "a4.mob", \
      attributes: [ \
        {id: "max_health", base: 16} \
      ], \
      Health: 16, \
      equipment: { \
        body: {id: "cod", components: {enchantments: {binding_curse: 1, vanishing_curse: 1, "a4:zzz/mob/common": 1}}}, \
        head: {id: "cut_copper"}, \
        chest: {id: "leather_chestplate", components: {dyed_color: 14438939, trim: {pattern: "flow", material: "copper"}}}, \
        feet: {id: "copper_boots"}, \
        mainhand: {id: "wooden_spear", components: {enchantments: {"a4:chaos": 1}, custom_name: {translate: "item.a4.mob.chaos_spear", italic: false}}} \
      }, \
      drop_chances: {head: 0, chest: 0, feet: 0, mainhand: 0}, \
      DeathLootTable: "a4:loots/mob/zombie" \
    }, \
    custom_spawn_rules: {block_light_limit: [0, 9]}, \
    equipment: {loot_table: "a4:mob_upgrade/offhand", slot_drop_chances: 0} \
  } \
}]

# Baby Zombie
# Delay: 2:00
# Count: 2
give @s spawner[custom_name="Baby Zombie", block_entity_data={ \
  id: "mob_spawner", Delay: 0, \
  MinSpawnDelay: 2400, MaxSpawnDelay: 2400, \
  SpawnRange: 1, SpawnCount: 2, MaxNearbyEntities: 6, RequiredPlayerRange: 12, \
  SpawnData: { \
    entity: { \
      id: "zombie", Team: "a4.mob", Tags: ["a4.mob.very_weak_to_fire"], \
      IsBaby: 1b, CustomName: {translate: "entity.a4.baby_zombie"}, \
      attributes: [ \
        {id: "max_health", base: 50} \
      ], \
      Health: 50, \
      equipment: { \
        body: {id: "cod", components: {enchantments: {binding_curse: 1, vanishing_curse: 1, "a4:zzz/mob/common": 1}}}, \
        head: {id: "copper_helmet"}, \
        chest: {id: "copper_chestplate"}, \
        legs: {id: "copper_leggings"}, \
        feet: {id: "copper_boots"} \
      }, \
      drop_chances: {head: 0, chest: 0, legs: 0, feet: 0}, \
      DeathLootTable: "a4:loots/mob/zombie", \
      Passengers: [ \
        { \
          id: "zombie", Team: "a4.mob", Tags: ["a4.mob.very_weak_to_fire"], \
          IsBaby: 1b, CustomName: {translate: "entity.a4.baby_zombie"}, \
          attributes: [ \
            {id: "max_health", base: 50} \
          ], \
          Health: 50, \
          equipment: { \
            body: {id: "cod", components: {enchantments: {binding_curse: 1, vanishing_curse: 1, "a4:zzz/mob/common": 1}}}, \
            head: {id: "copper_helmet"}, \
            chest: {id: "copper_chestplate"}, \
            legs: {id: "copper_leggings"}, \
            feet: {id: "copper_boots"} \
          }, \
          drop_chances: {head: 0, chest: 0, legs: 0, feet: 0}, \
          DeathLootTable: "a4:loots/mob/zombie" \
        } \
      ] \
    }, \
    custom_spawn_rules: {block_light_limit: [0, 9]}, \
    equipment: {loot_table: "a4:mob_upgrade/melee_weapon", slot_drop_chances: 0} \
  } \
}]

# Melee Skeleton
# Delay: 2:00
# Count: 4
give @s spawner[custom_name="Melee Skeleton", block_entity_data={ \
  id: "mob_spawner", Delay: 0, \
  MinSpawnDelay: 2400, MaxSpawnDelay: 2400, \
  SpawnRange: 1, SpawnCount: 4, MaxNearbyEntities: 6, RequiredPlayerRange: 12, \
  SpawnData: { \
    entity: { \
      id: "skeleton", Team: "a4.mob", \
      attributes: [ \
        {id: "max_health", base: 13}, \
        {id: "movement_speed", base: 0.33} \
      ], \
      Health: 13, \
      equipment: { \
        body: {id: "cod", components: {enchantments: {binding_curse: 1, vanishing_curse: 1, "a4:zzz/mob/common": 1}}}, \
        chest: {id: "chainmail_chestplate"}, \
        mainhand: {id: "bone", components: {enchantments: {"a4:fire_bane": 1}}} \
      }, \
      drop_chances: {chest: 0, mainhand: 0}, \
      DeathLootTable: "a4:loots/mob/melee_skeleton" \
    }, \
    custom_spawn_rules: {block_light_limit: [0, 9]} \
  } \
}]

# Invisible Melee Skeleton
# Delay: 3:00
# Count: 1
give @s spawner[custom_name="Invisible Skeleton", block_entity_data={ \
  id: "mob_spawner", Delay: 0, \
  MinSpawnDelay: 3600, MaxSpawnDelay: 3600, \
  SpawnRange: 1, SpawnCount: 1, MaxNearbyEntities: 6, RequiredPlayerRange: 12, \
  SpawnData: { \
    entity: { \
      id: "skeleton", Team: "a4.mob", \
      attributes: [ \
        {id: "max_health", base: 14}, \
        {id: "burning_time", base: 100, modifiers: [{id: "a4:mob_bonus", amount: -0.9999, operation: "add_multiplied_total"}]} \
      ], \
      Health: 14, \
      active_effects: [ \
        {id: "invisibility", duration: -1, show_particles: 0b} \
      ], \
      equipment: { \
        body: {id: "cod", components: {enchantments: {binding_curse: 1, vanishing_curse: 1, "a4:zzz/mob/common": 1, "a4:zzz/mob/invisible_skeleton": 1}}}, \
        mainhand: {id: "copper_sword", components: {enchantments: {sharpness: 3, "a4:zzz/mob/bypass_armor": 1}, item_model: "a4:translucent_sword"}} \
      }, \
      drop_chances: {mainhand: 0}, \
      DeathLootTable: "a4:loots/mob/melee_skeleton" \
    }, \
    custom_spawn_rules: {block_light_limit: [0, 9]} \
  } \
}]

# Ranged Skeleton
# Delay: 2:00
# Count: 2
give @s spawner[custom_name="Ranged Skeleton (Copper)", block_entity_data={ \
  id: "mob_spawner", Delay: 0, \
  MinSpawnDelay: 2400, MaxSpawnDelay: 2400, \
  SpawnRange: 1, SpawnCount: 2, MaxNearbyEntities: 6, RequiredPlayerRange: 12, \
  SpawnData: { \
    entity: { \
      id: "stray", Team: "a4.mob", \
      attributes: [ \
        {id: "max_health", base: 14} \
      ], \
      Health: 14, \
      equipment: { \
        body: {id: "cod", components: {enchantments: {binding_curse: 1, vanishing_curse: 1, "a4:zzz/mob/common": 1}}}, \
        head: {id: "oxidized_copper_grate"}, \
        chest: {id: "leather_chestplate", components: {dyed_color: 3837017, trim: {pattern: "sentry", material: "iron"}}}, \
        mainhand: {id: "bow", components: {enchantments: {"a4:zzz/mob/remove_arrow_effect": 1}}} \
      }, \
      drop_chances: {head: 0, chest: 0, mainhand: 0}, \
      DeathLootTable: "a4:loots/mob/ranged_skeleton" \
    }, \
    custom_spawn_rules: {block_light_limit: [0, 9]} \
  } \
}]
give @s spawner[custom_name="Ranged Skeleton (Leaves)", block_entity_data={ \
  id: "mob_spawner", Delay: 0, \
  MinSpawnDelay: 2400, MaxSpawnDelay: 2400, \
  SpawnRange: 1, SpawnCount: 2, MaxNearbyEntities: 6, RequiredPlayerRange: 12, \
  SpawnData: { \
    entity: { \
      id: "bogged", Team: "a4.mob", \
      sheared: 1b, \
      attributes: [ \
        {id: "max_health", base: 14} \
      ], \
      Health: 14, \
      equipment: { \
        body: {id: "cod", components: {enchantments: {binding_curse: 1, vanishing_curse: 1, "a4:zzz/mob/common": 1}}}, \
        head: {id: "cod", components: {item_model: "a4:misc/jungle_leaves"}}, \
        chest: {id: "leather_chestplate", components: {dyed_color: 7844892, trim: {pattern: "sentry", material: "emerald"}}}, \
        mainhand: {id: "bow", components: {enchantments: {"a4:zzz/mob/remove_arrow_effect": 1}}} \
      }, \
      drop_chances: {head: 0, chest: 0, mainhand: 0}, \
      DeathLootTable: "a4:loots/mob/ranged_skeleton" \
    }, \
    custom_spawn_rules: {block_light_limit: [0, 9]} \
  } \
}]

# Shadow Sniper
# Delay: 2:00
# Count: 1
give @s spawner[custom_name="Shadow Sniper", block_entity_data={ \
  id: "mob_spawner", Delay: 0, \
  MinSpawnDelay: 2400, MaxSpawnDelay: 2400, \
  SpawnRange: 1, SpawnCount: 1, MaxNearbyEntities: 6, RequiredPlayerRange: 12, \
  SpawnData: { \
    entity: { \
      id: "stray", Team: "a4.mob", \
      CustomName: {translate: "entity.a4.shadow_sniper"}, \
      attributes: [ \
        {id: "max_health", base: 16} \
      ], \
      Health: 16, \
      equipment: { \
        body: {id: "cod", components: {enchantments: {binding_curse: 1, vanishing_curse: 1, "a4:zzz/mob/common": 1}}}, \
        head: {id: "crying_obsidian"}, \
        chest: {id: "chainmail_chestplate", components: {trim: {pattern: "eye", material: "amethyst"}}}, \
        legs: {id: "chainmail_leggings", components: {trim: {pattern: "eye", material: "amethyst"}}}, \
        feet: {id: "chainmail_boots", components: {trim: {pattern: "eye", material: "amethyst"}}}, \
        mainhand: {id: "bow", components: {enchantments: {"a4:zzz/mob/remove_arrow_effect": 1, "a4:zzz/mob/dark_bane": 1}}} \
      }, \
      drop_chances: {head: 0, chest: 0, legs: 0, feet: 0, mainhand: 0}, \
      DeathLootTable: "a4:loots/mob/ranged_skeleton" \
    }, \
    custom_spawn_rules: {block_light_limit: [0, 9]} \
  } \
}]

# Firework Pillager
# Delay: 5:00
# Count: 1
give @s spawner[custom_name="Gunner Pillager", block_entity_data={ \
  id: "mob_spawner", Delay: 0, \
  MinSpawnDelay: 6000, MaxSpawnDelay: 6000, \
  SpawnRange: 1, SpawnCount: 1, MaxNearbyEntities: 6, RequiredPlayerRange: 12, \
  SpawnData: { \
    entity: { \
      id: "pillager", Team: "a4.mob", \
      CustomName: {translate: "entity.a4.firework_pillager"}, \
      attributes: [ \
        {id: "max_health", base: 18} \
      ], \
      Health: 18, \
      equipment: { \
        body: {id: "cod", components: {enchantments: {binding_curse: 1, vanishing_curse: 1, "a4:zzz/mob/common": 1}}}, \
        mainhand: {id: "crossbow", components: {enchantments: {"a4:zzz/mob/crossbow": 1, "a4:zzz/mob/gunner": 1}}}, \
        offhand: {id: "firework_rocket", components: {fireworks: {flight_duration: 2, explosions: [{shape: "burst", colors: [0, 1972029, 2562909]}, {shape: "burst", colors: [0, 1972029, 2562909]}, {shape: "burst", colors: [0, 1972029, 2562909]}, {shape: "burst", colors: [4006080]}, {shape: "burst", colors: [4006080]}, {shape: "burst", colors: [4006080]}]}}} \
      }, \
      drop_chances: {mainhand: 0, offhand: 0}, \
      DeathLootTable: "" \
    }, \
    custom_spawn_rules: {block_light_limit: [0, 9]} \
  } \
}]

# Creeper
# Delay: 2:00
# Count: 1
give @s spawner[block_entity_data={ \
  id: "mob_spawner", Delay: 0, \
  MinSpawnDelay: 2400, MaxSpawnDelay: 2400, \
  SpawnRange: 1, SpawnCount: 1, MaxNearbyEntities: 6, RequiredPlayerRange: 12, \
  SpawnData: { \
    entity: { \
      id: "creeper", Team: "a4.mob", \
      attributes: [ \
        {id: "max_health", base: 14} \
      ], \
      Health: 14, \
      equipment: { \
        body: {id: "cod", components: {enchantments: {binding_curse: 1, vanishing_curse: 1, "a4:zzz/mob/common": 1}}} \
      }, \
      drop_chances: {}, \
      DeathLootTable: "a4:loots/mob/creeper" \
    }, \
    custom_spawn_rules: {block_light_limit: [0, 9]} \
  } \
}]

# Blaze
# Delay: 2:30
# Count: 2
give @s spawner[block_entity_data={ \
  id: "mob_spawner", Delay: 0, \
  MinSpawnDelay: 3000, MaxSpawnDelay: 3000, \
  SpawnRange: 2, SpawnCount: 2, MaxNearbyEntities: 6, RequiredPlayerRange: 16, \
  SpawnData: { \
    entity: { \
      id: "blaze", Team: "a4.mob", \
      attributes: [ \
        {id: "max_health", base: 14} \
      ], \
      Health: 14, \
      equipment: { \
        body: {id: "cod", components: {enchantments: {binding_curse: 1, vanishing_curse: 1, "a4:zzz/mob/common": 1}}} \
      }, \
      drop_chances: {} \
    }, \
    custom_spawn_rules: {block_light_limit: [0, 9]} \
  } \
}]

# Ghast
# Delay: 3:00
# Count: 1
give @s spawner[block_entity_data={ \
  id: "mob_spawner", Delay: 0, \
  MinSpawnDelay: 3600, MaxSpawnDelay: 3600, \
  SpawnRange: 3, SpawnCount: 1, MaxNearbyEntities: 6, RequiredPlayerRange: 16, \
  SpawnData: { \
    entity: { \
      id: "ghast", Team: "a4.mob", \
      attributes: [ \
        {id: "max_health", base: 20} \
      ], \
      Health: 20, \
      DeathLootTable: "a4:loots/mob/ghast" \
    }, \
    custom_spawn_rules: {block_light_limit: [0, 9]} \
  } \
}]
