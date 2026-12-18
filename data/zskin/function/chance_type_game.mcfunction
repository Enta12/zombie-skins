# Admin: same as zskin:chance_type, but used only while the island is on (#active = 1).
# /function zskin:chance_type_game {type:"minecraft:zombie",value:50}
$data modify storage zskin:config chances_game."$(type)" set value $(value)
$tellraw @s {"text":"[Zombie skins] $(type), island on : $(value) per mille.","color":"green"}
