# Adds up the weights of the variants left in zskin:tmp rest.
data modify storage zskin:tmp cur set from storage zskin:tmp rest[0]
function zskin:weight with storage zskin:tmp cur
scoreboard players operation #total zskin.main += #w zskin.main
data remove storage zskin:tmp rest[0]
execute if data storage zskin:tmp rest[0] run function zskin:sum
