# Unloaded terrain does not count as a broken core.
$execute positioned 0.0 0.0 0.0 positioned ~$(x) ~$(y) ~$(z) if loaded ~ ~ ~ unless block ~ ~ ~ minecraft:diamond_ore run return 1
return 0
