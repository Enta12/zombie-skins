# Walks zskin:tmp rest and stops on the variant that contains the draw (#r).
data modify storage zskin:tmp cur set from storage zskin:tmp rest[0]
function zskin:weight with storage zskin:tmp cur
execute if score #r zskin.main < #w zskin.main run return run data modify storage zskin:tmp v set from storage zskin:tmp cur
scoreboard players operation #r zskin.main -= #w zskin.main
data remove storage zskin:tmp rest[0]
execute if data storage zskin:tmp rest[0] run function zskin:walk
