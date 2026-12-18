# Macro: $(type) = entity id of the mob. Keeps in zskin:tmp pool the skins made for that mob type.
data modify storage zskin:tmp pool set value []
$data modify storage zskin:tmp pool set from storage zskin:config skins[{mob:"$(type)"}]
