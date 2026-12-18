# On load: makes sure every registered skin has its team (recursive over zskin:tmp rest).
data modify storage zskin:tmp rest set from storage zskin:config skins
execute if data storage zskin:tmp rest[0] run function zskin:init_teams_one
