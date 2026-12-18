# Weighted random draw of a variant. A player's chance is proportional to
# (#base + that player's score on the scoreboard Deaths; default base 0 = strictly proportional), split between their skins by each skin's weight.
# Result: zskin:tmp v (unset when the list is empty).
data remove storage zskin:tmp v
data modify storage zskin:tmp rest set from storage zskin:config skins
scoreboard players set #flat zskin.main 0
scoreboard players set #total zskin.main 0
execute if data storage zskin:tmp rest[0] run function zskin:sum
# Nobody has any death: draw again with every player counting the same
execute unless score #total zskin.main matches 1.. run scoreboard players set #flat zskin.main 1
execute if score #flat zskin.main matches 1 run data modify storage zskin:tmp rest set from storage zskin:config skins
execute if score #flat zskin.main matches 1 run function zskin:sum
execute unless score #total zskin.main matches 1.. run return 0
execute store result score #r zskin.main run random value 0..1000000
scoreboard players operation #r zskin.main %= #total zskin.main
data modify storage zskin:tmp rest set from storage zskin:config skins
function zskin:walk
