# @s = chosen zombie. zskin:tmp v = the variant drawn by zskin/pick.
# The zombie stays a real, visible zombie. Its variant is marked by the team zskin.<id>:
# the ETF client mod (Entity Texture Features) reads that team and applies the skin from the
# resource pack (the server resource pack, optifine/random/entity/zombie/zombie.properties).
# Without ETF players just see a vanilla zombie.
tag @s add zskin.skin
function zskin:spawn_m with storage zskin:tmp v
