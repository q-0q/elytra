# The temporary probe captures the true surface, not the management marker.
data modify entity @e[type=minecraft:marker,tag=meteorite.current,limit=1] data.meteorite.impact set value {}
data modify entity @e[type=minecraft:marker,tag=meteorite.current,limit=1] data.meteorite.impact.x set from entity @s Pos[0]
data modify entity @e[type=minecraft:marker,tag=meteorite.current,limit=1] data.meteorite.impact.y set from entity @s Pos[1]
data modify entity @e[type=minecraft:marker,tag=meteorite.current,limit=1] data.meteorite.impact.z set from entity @s Pos[2]
kill @s
