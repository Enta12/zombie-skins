# Admin: optional boss health for a skin (default: normal zombie health, nothing is set).
# /function zskin:set_health {id:"enta12",health:100}   |   reset: /function zskin:reset_health {id:"enta12"}
$data modify storage zskin:config skins[{id:"$(id)"}].health set value $(health)
$tellraw @s {"text":"[Zombie skins] Vie de $(id) : $(health).","color":"green"}
