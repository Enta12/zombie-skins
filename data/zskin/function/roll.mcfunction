# @s = zombie that has never been rolled (at @s). Rolls once whether it becomes a skin zombie.
# Runs at any time (in or out of a game). The tag is set first so each zombie rolls only once.
tag @s add zskin.rolled
execute if entity @s[nbt={IsBaby:1b}] run return 0
execute on vehicle run return 0
execute store result score #r zskin.main run random value 0..999
execute unless score #r zskin.main < #chance zskin.main run return 0
execute store result score #n zskin.main run data get storage zskin:config skins
execute unless score #n zskin.main matches 1.. run return 0
function zskin:pick
execute unless data storage zskin:tmp v run return 0
function zskin:spawn
