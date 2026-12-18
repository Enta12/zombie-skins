# Admin: unregister a skin. /function zskin:remove {id:"enta12"}
$data remove storage zskin:config skins[{id:"$(id)"}]
$tellraw @s {"text":"[Zombie skins] Skin de zombie retire : $(id)","color":"yellow"}
