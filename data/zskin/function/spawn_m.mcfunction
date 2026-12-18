# Macro: $(id) of a variant in zskin:config skins.
$team join zskin.$(id) @s
# Optional boss health: only when the variant has a health field
execute if data storage zskin:tmp v.health run function zskin:set_hp with storage zskin:tmp v
# Variant gear, same format as the entity "equipment" field: {mainhand:{id:"iron_sword",count:1},head:{...}}
execute if data storage zskin:tmp v.equipment run data modify entity @s equipment merge from storage zskin:tmp v.equipment
