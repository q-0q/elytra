# Placeholder model pieces are cosmetic and bound to the exact landing ID.
$data merge entity @s $(nbt)
tag @s add meteorite.flight
scoreboard players operation @s elytra.id = @e[type=minecraft:marker,tag=meteorite.current,limit=1] elytra.id
