# Macro: $(id). Moves zombies from the old team muerte.zs_<id> to zskin.<id>.
$team add zskin.$(id)
$team join zskin.$(id) @e[type=minecraft:zombie,team=muerte.zs_$(id)]
$team remove muerte.zs_$(id)
