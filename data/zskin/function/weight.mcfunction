# Macro: $(player) $(weight) of the current variant (zskin:tmp cur). Result in #w:
#   #w = (#base + deaths of the player; 1 for everyone while nobody has a death) * 1000 * weight / (sum of the weights of that player's skins)
# so a player with several skins is no more likely than one with a single skin.
scoreboard players set #d zskin.main 0
$execute if score $(player) Deaths matches 0.. run scoreboard players operation #d zskin.main = $(player) Deaths
scoreboard players operation #share zskin.main = #base zskin.main
scoreboard players operation #share zskin.main += #d zskin.main
# Nobody has any death yet: every player counts the same
execute if score #flat zskin.main matches 1 run scoreboard players set #share zskin.main 1
scoreboard players set #sumw zskin.main 0
data modify storage zskin:tmp tgt set value {}
data modify storage zskin:tmp tgt.player set from storage zskin:tmp cur.player
data modify storage zskin:tmp all set from storage zskin:config skins
execute if data storage zskin:tmp all[0] run function zskin:sumw
$scoreboard players set #w zskin.main $(weight)
scoreboard players operation #w zskin.main *= #share zskin.main
scoreboard players operation #w zskin.main *= #1000 zskin.main
execute if score #sumw zskin.main matches 0 run scoreboard players set #sumw zskin.main 1
scoreboard players operation #w zskin.main /= #sumw zskin.main
execute if score #w zskin.main matches ..0 run scoreboard players set #w zskin.main 1
