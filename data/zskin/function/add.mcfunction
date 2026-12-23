# Admin: register a skin. A player can have several (same player, different id). Each skin is for ONE mob type.
# /function zskin:add {id:"enta12",player:"Enta12",mob:"minecraft:zombie"}
#   id     lowercase letters, digits, _ ; must be unique ; it becomes the team zskin.<id>
#   player player name whose Deaths score raises the odds of this skin
#   mob    entity id of the mob that wears it (zombie, husk, drowned, zombie_villager, parched, frostbite, ...)
# The mob keeps its normal health. Optional extras:
#   /function zskin:set_weight {id:"enta12",weight:2}   relative odds among that player's skins of the same mob (default 1)
#   /function zskin:set_health {id:"enta12",health:100} health override (default: normal health)
# The texture itself is declared in the resource pack (tools/add_zombie_skin.py).
$team add zskin.$(id)
$data remove storage zskin:config skins[{id:"$(id)"}]
$data modify storage zskin:config skins append value {id:"$(id)",player:"$(player)",mob:"$(mob)",weight:1}
$tellraw @s {"text":"[Zombie skins] Skin registered: $(id) ($(player), $(mob))","color":"green"}
