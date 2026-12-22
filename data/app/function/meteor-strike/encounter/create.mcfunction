# Persistent hub marker. Ownership survives unloading the site.
data modify entity @s data.meteorite set from entity @e[type=minecraft:marker,tag=meteorite.current,limit=1] data.meteorite
data modify entity @s data.location set from entity @e[type=minecraft:marker,tag=meteorite.current,limit=1] data.location
data modify entity @s data.id set from entity @e[type=minecraft:marker,tag=meteorite.current,limit=1] data.id
scoreboard players operation @s elytra.id = @e[type=minecraft:marker,tag=meteorite.current,limit=1] elytra.id
scoreboard players operation @s meteorite.radius = @e[type=minecraft:marker,tag=meteorite.current,limit=1] meteorite.radius
scoreboard players set @s meteorite.fx 0
tag @s add meteorite.encounter
return 1
