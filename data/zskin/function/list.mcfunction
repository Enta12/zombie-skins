# Admin: skins, spawn chance and base weight
tellraw @s [{"text":"[Zombie skins] Zombies a skin : ","color":"yellow"},{"score":{"name":"#chance","objective":"zskin.main"},"color":"white"},{"text":" pour mille par zombie, poids de base ","color":"gray"},{"score":{"name":"#base","objective":"zskin.main"},"color":"white"}]
tellraw @s {"nbt":"skins","storage":"zskin:config","color":"gray"}
