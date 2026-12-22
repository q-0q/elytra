# Verify the callback entity is close to the requested spawn location.
$execute positioned 0.0 0.0 0.0 positioned ~$(x) ~$(y) ~$(z) unless entity @s[distance=..2] run return 0
tag @s add mob.owned
$tag @s add mob.type.$(type)
scoreboard players operation @s elytra.id = #owner mobs.state
scoreboard players set #pending mobs.state 2
return 1
