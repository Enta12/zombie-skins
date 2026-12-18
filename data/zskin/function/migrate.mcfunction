# Copies the skins, odds and live zombies' teams from the old muerte:config storage.
data modify storage zskin:config skins set from storage muerte:config zombie_skins
scoreboard players operation #chance zskin.main = #chance muerte.zskin
scoreboard players operation #base zskin.main = #base muerte.zskin
tag @e[type=minecraft:zombie,tag=muerte.zrolled] add zskin.rolled
data modify storage zskin:tmp rest set from storage zskin:config skins
execute if data storage zskin:tmp rest[0] run function zskin:migrate_one
