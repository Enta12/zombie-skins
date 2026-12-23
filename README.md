# Zombie skins: datapack

Server-wide datapack: any spawned zombie may get a registered player skin. Works in or out of any game mode. It is a real, visible zombie placed in the team `zskin.<id>`; the **[Entity Texture Features (ETF)](https://modrinth.com/mod/entitytexturefeatures)** client mod shows the skin from the server resource pack. Without ETF players see a vanilla zombie.

**Version:** Java Edition 26.x (same pack format range as the other server datapacks).

## Install

1. Put the release zip (or this folder) in the world's `datapacks/` folder, then `/reload`.
2. Add the skin textures to the server resource pack (`tools/add_zombie_skin.py` in the resource pack repo).

## Commands (admin)

| Function | Effect |
|---|---|
| `zskin:add {id:"enta12",player:"Enta12",mob:"minecraft:zombie"}` | Register a skin **for one mob type** (zombie, husk, drowned, zombie_villager, parched, frostbite). A player may have several skins (different ids), also for different mobs. |
| `zskin:remove {id:"enta12"}`, `zskin:list`, `zskin:clear` | Remove, list, clear skins. |
| `zskin:set_weight {id,weight}` | Relative odds among one player's skins (default 1). |
| `zskin:set_health {id,health}` / `zskin:reset_health {id}` | Boss health for a skin (default: normal zombie health). |
| `zskin:chance {value:N}` | Per mille chance that a spawned zombie gets a skin (default 15 = 1.5 %). |
| `zskin:chance_type {type:"minecraft:drowned",value:N}` | Chance (per mille) for another mob type: zombie, husk, drowned, zombie_villager, parched, frostbite (tag `zskin:skinnable`). Types other than zombie are off until set. The resource pack needs skins for that mob. |
| `zskin:chance_game {value:N}`, `zskin:chance_type_game {type,value}` | Rates used only while the island is on (`#active` = 1). |
| `zskin:base {value:N}` | Base weight added to each player's deaths (default 0). |

Each mob only draws among the skins made for it. A player's odds are proportional to their vanilla `Deaths` scoreboard, split between their skins by weight. Optional `equipment` in a stored entry is merged onto the zombie.

## API for other datapacks

- Skin list: `storage zskin:config skins` (each entry has `id`, `player`, `mob`, `weight`). Skins registered before mob types existed become zombie skins on load.
- `function zskin:pick` draws a skin into `storage zskin:tmp v`; `function zskin:spawn` (as the zombie) applies `zskin:tmp v` to it.
- Tag `zskin.rolled` on a zombie stops it from being rolled.

- `function zskin:island_on` / `zskin:island_off`: called by Muerte at game start and end to switch to the island rates.

Used by the Muerte datapack (Avatars).

## Migrating from muerte-datapack

On first load, skins, odds and the teams of live zombies are copied from the old `muerte:config` storage (`zskin:migrate`). Load both packs at once the first time; afterwards the data lives only here.
