scoreboard objectives add zskin.main dummy
# Skin odds use the vanilla scoreboard "Deaths" (deathCount criterion), created here if the world has none
scoreboard objectives add Deaths deathCount
scoreboard players set #1000 zskin.main 1000
scoreboard players set #4 zskin.main 4

# One-time migration from the old Muerte datapack (skins used to live in muerte:config)
execute unless data storage zskin:config migrated if data storage muerte:config zombie_skins run function zskin:migrate

# Defaults (never overwrite)
execute unless score #chance zskin.main matches 0.. run scoreboard players set #chance zskin.main 15
execute unless score #base zskin.main matches 0.. run scoreboard players set #base zskin.main 0
execute unless data storage zskin:config skins run data modify storage zskin:config skins set value []
data modify storage zskin:config migrated set value 1b
execute unless score #active zskin.main matches 0.. run scoreboard players set #active zskin.main 0
execute unless data storage zskin:config chances run data modify storage zskin:config chances set value {}
execute unless data storage zskin:config chances_game run data modify storage zskin:config chances_game set value {}
function zskin:normalize
function zskin:init_teams
