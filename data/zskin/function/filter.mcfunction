# Macro: $(type) = entity id of the mob. Keeps in zskin:tmp pool the skins made for that mob type.
# "append from" adds every match; "set from" would keep only the last match and turn pool into a single
# compound instead of a list, which made every draw come back empty.
data modify storage zskin:tmp pool set value []
$data modify storage zskin:tmp pool append from storage zskin:config skins[{mob:"$(type)"}]
