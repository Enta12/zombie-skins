# One-time: skins registered before mob types existed are zombie skins.
scoreboard players set #i zskin.main 0
execute store result score #len zskin.main run data get storage zskin:config skins
execute if score #len zskin.main matches 1.. run function zskin:normalize_next
