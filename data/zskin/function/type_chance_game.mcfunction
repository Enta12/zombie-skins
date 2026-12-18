# Macro: $(type). Per-type chance override while #active is 1 (island on), set with zskin:chance_type_game.
$execute if data storage zskin:config chances_game."$(type)" store result score #c zskin.main run data get storage zskin:config chances_game."$(type)"
