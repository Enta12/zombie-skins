# @s = a skinnable mob (entity type tag zskin:skinnable) that has never been rolled (at @s). Rolls once whether it gets a skin.
# Runs at any time (in or out of a game). The tag is set first so each mob rolls only once.
tag @s add zskin.rolled
execute if entity @s[nbt={IsBaby:1b}] run return 0
execute on vehicle run return 0
# Chance (per mille) for this mob: zombies use the default (or the island one while #active is 1), other types
# are off (0) until zskin:chance_type sets them. Per-type values override both.
scoreboard players set #c zskin.main 0
execute if entity @s[type=minecraft:zombie] run scoreboard players operation #c zskin.main = #chance zskin.main
execute if entity @s[type=minecraft:zombie] if score #active zskin.main matches 1 if score #chance_game zskin.main matches 0.. run scoreboard players operation #c zskin.main = #chance_game zskin.main
data modify storage zskin:tmp t set value {}
data modify storage zskin:tmp t.type set from entity @s id
function zskin:type_chance with storage zskin:tmp t
execute if score #active zskin.main matches 1 run function zskin:type_chance_game with storage zskin:tmp t
execute store result score #r zskin.main run random value 0..999
execute unless score #r zskin.main < #c zskin.main run return 0
execute store result score #n zskin.main run data get storage zskin:config skins
execute unless score #n zskin.main matches 1.. run return 0
function zskin:pick
execute unless data storage zskin:tmp v run return 0
function zskin:spawn
