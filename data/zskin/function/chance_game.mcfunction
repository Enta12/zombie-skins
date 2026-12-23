# Admin: default zombie chance (per mille, 0-1000) while the island is on (#active = 1). /function zskin:chance_game {value:50}
$scoreboard players set #chance_game zskin.main $(value)
execute if score #chance_game zskin.main matches ..-1 run scoreboard players set #chance_game zskin.main 0
execute if score #chance_game zskin.main matches 1001.. run scoreboard players set #chance_game zskin.main 1000
$tellraw @s {"text":"[Zombie skins] Island on : $(value) per mille.","color":"green"}
