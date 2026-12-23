# Admin: chance (per mille, 0-1000) that a given mob type gets a skin. Other types than zombie are off by default.
# /function zskin:chance_type {type:"minecraft:drowned",value:20}
# Allowed types: tag zskin:skinnable (zombie, husk, drowned, zombie_villager, parched, frostbite). The skin must exist in the resource pack for that mob.
$data modify storage zskin:config chances."$(type)" set value $(value)
$tellraw @s {"text":"[Zombie skins] $(type) : $(value) per mille.","color":"green"}
