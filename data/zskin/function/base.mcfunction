# Admin: base weight added to every player's deaths when drawing a skin (default 0 = strictly proportional;
# a positive value lets players with few or no deaths appear more often). /function zskin:base {value:1}
$scoreboard players set #base zskin.main $(value)
execute if score #base zskin.main matches ..-1 run scoreboard players set #base zskin.main 0
$tellraw @s {"text":"[Zombie skins] Poids de base des skins de zombie : $(value).","color":"green"}
