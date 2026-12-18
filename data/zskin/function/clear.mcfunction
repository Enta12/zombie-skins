# Admin: unregister every skin (no more skin zombies spawn)
data modify storage zskin:config skins set value []
tellraw @s {"text":"[Zombie skins] Skins de zombie vides.","color":"green"}
