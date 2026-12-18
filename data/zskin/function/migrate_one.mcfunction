data modify storage zskin:tmp cur set from storage zskin:tmp rest[0]
function zskin:migrate_team with storage zskin:tmp cur
data remove storage zskin:tmp rest[0]
execute if data storage zskin:tmp rest[0] run function zskin:migrate_one
