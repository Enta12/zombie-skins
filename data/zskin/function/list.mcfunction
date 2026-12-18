# Admin: skins, spawn chance and base weight
tellraw @s [{"text":"[Zombie skins] Zombies a skin : ","color":"yellow"},{"score":{"name":"#chance","objective":"zskin.main"},"color":"white"},{"text":" pour mille par zombie, poids de base ","color":"gray"},{"score":{"name":"#base","objective":"zskin.main"},"color":"white"}]
tellraw @s {"nbt":"skins","storage":"zskin:config","color":"gray"}
tellraw @s [{"text":"Island on: ","color":"gray"},{"score":{"name":"#chance_game","objective":"zskin.main"},"color":"white"},{"text":" per mille (active: ","color":"gray"},{"score":{"name":"#active","objective":"zskin.main"},"color":"white"},{"text":")","color":"gray"}]
tellraw @s [{"text":"Per type: ","color":"gray"},{"nbt":"chances","storage":"zskin:config","color":"white"},{"text":" island: ","color":"gray"},{"nbt":"chances_game","storage":"zskin:config","color":"white"}]
