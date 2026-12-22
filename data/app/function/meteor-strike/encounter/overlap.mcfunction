# Called at the candidate site before a controller is allocated.
scoreboard players set #overlap meteorite.state 0
scoreboard players operation #incoming_radius meteorite.state = @s meteorite.radius
execute as @e[type=minecraft:marker,tag=meteorite.encounter] unless score #overlap meteorite.state matches 1 run function app:meteor-strike/encounter/probe_origin
return run scoreboard players get #overlap meteorite.state
