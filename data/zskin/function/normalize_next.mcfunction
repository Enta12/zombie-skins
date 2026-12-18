execute store result storage zskin:tmp n int 1 run scoreboard players get #i zskin.main
function zskin:normalize_one with storage zskin:tmp
scoreboard players add #i zskin.main 1
execute if score #i zskin.main < #len zskin.main run function zskin:normalize_next
