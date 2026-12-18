# Sums the weights of the skins of zskin:tmp tgt.player.
data modify storage zskin:tmp e set from storage zskin:tmp all[0]
scoreboard players set #t zskin.main 0
function zskin:sumw_one with storage zskin:tmp tgt
scoreboard players operation #sumw zskin.main += #t zskin.main
data remove storage zskin:tmp all[0]
execute if data storage zskin:tmp all[0] run function zskin:sumw
