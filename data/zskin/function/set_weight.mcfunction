# Admin: relative odds of a skin among its player's own skins (default 1).
# /function zskin:set_weight {id:"enta12",weight:2}
$data modify storage zskin:config skins[{id:"$(id)"}].weight set value $(weight)
$tellraw @s {"text":"[Zombie skins] Poids de $(id) : $(weight).","color":"green"}
