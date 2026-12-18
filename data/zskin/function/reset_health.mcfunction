# Admin: back to normal zombie health for a skin. /function zskin:reset_health {id:"enta12"}
$data remove storage zskin:config skins[{id:"$(id)"}].health
$tellraw @s {"text":"[Zombie skins] $(id) : vie normale.","color":"green"}
