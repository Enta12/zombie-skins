# Admin: chance (per mille, 0-1000) that a spawned zombie gets a skin, in or out of a game.
# /function zskin:chance {value:20}  (20 = 2 %)
$scoreboard players set #chance zskin.main $(value)
execute if score #chance zskin.main matches ..-1 run scoreboard players set #chance zskin.main 0
execute if score #chance zskin.main matches 1001.. run scoreboard players set #chance zskin.main 1000
$tellraw @s {"text":"[Zombie skins] Zombies a skin : $(value) pour mille par zombie apparu.","color":"green"}
