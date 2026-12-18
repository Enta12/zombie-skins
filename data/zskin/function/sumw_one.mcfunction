# Macro: $(player). Reads the weight of zskin:tmp e when it belongs to that player.
$execute if data storage zskin:tmp e{player:"$(player)"} store result score #t zskin.main run data get storage zskin:tmp e.weight
