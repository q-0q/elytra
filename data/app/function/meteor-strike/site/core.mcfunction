# The diamond ore stays inside a solid, breakable glass crystal.
execute unless block ~ ~-1 ~ #app:meteor-strike/floor_support run return 0
execute unless block ~ ~1 ~ minecraft:air run return 0
setblock ~ ~1 ~ minecraft:diamond_ore keep
execute unless block ~ ~1 ~ minecraft:diamond_ore run return 0
$function app:meteor-strike/terrain/generated/$(preset)/shell
# Lift anyone caught by the new solid crystal to its surface.
execute positioned ~-2 ~-1 ~-2 as @a[dx=4,dy=13,dz=4,gamemode=!spectator] at @s if block ~ ~ ~ #app:meteor-strike/crystal positioned over motion_blocking_no_leaves run tp @s ~ ~ ~
execute positioned ~-2 ~-1 ~-2 as @a[dx=4,dy=13,dz=4,gamemode=!spectator] at @s if block ~ ~1 ~ #app:meteor-strike/crystal positioned over motion_blocking_no_leaves run tp @s ~ ~ ~
execute positioned ~ ~1 ~ summon minecraft:marker run function app:meteor-strike/site/save_core
