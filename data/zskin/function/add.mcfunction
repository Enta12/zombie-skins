# Admin: register a skin. A player can have several (same player, different id).
# /function zskin:add {id:"enta12",player:"Enta12"}
#   id     lowercase letters, digits, _ ; must be unique ; it becomes the team zskin.<id>
#   player player name whose Deaths score raises the odds of this skin
# The zombie keeps normal zombie health. Optional extras:
#   /function zskin:set_weight {id:"enta12",weight:2}   relative odds among that player's skins (default 1)
#   /function zskin:set_health {id:"enta12",health:100} boss health (default: normal zombie health)
# The texture itself is declared in the resource pack (the server resource pack, tools/add_zombie_skin.py).
$team add zskin.$(id)
$data remove storage zskin:config skins[{id:"$(id)"}]
$data modify storage zskin:config skins append value {id:"$(id)",player:"$(player)",weight:1}
$tellraw @s {"text":"[Zombie skins] Skin de zombie enregistre : $(id) ($(player))","color":"green"}
