# Copy the absolute ore position to the active controller, then remove the temporary marker.
data modify entity @e[type=minecraft:marker,tag=meteorite.current,limit=1] data.meteorite.core set value {}
data modify entity @e[type=minecraft:marker,tag=meteorite.current,limit=1] data.meteorite.core.x set from entity @s Pos[0]
data modify entity @e[type=minecraft:marker,tag=meteorite.current,limit=1] data.meteorite.core.y set from entity @s Pos[1]
data modify entity @e[type=minecraft:marker,tag=meteorite.current,limit=1] data.meteorite.core.z set from entity @s Pos[2]
kill @s
