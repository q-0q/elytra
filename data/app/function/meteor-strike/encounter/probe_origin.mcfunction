scoreboard players operation #spacing meteorite.state = #incoming_radius meteorite.state
scoreboard players add #spacing meteorite.state 9
scoreboard players operation #spacing meteorite.state += @s meteorite.radius
data modify storage meteorite:runtime overlap set from entity @s data.location
execute store result storage meteorite:runtime overlap.limit int 1 run scoreboard players get #spacing meteorite.state
execute summon minecraft:marker run function app:meteor-strike/encounter/probe with storage meteorite:runtime overlap
data remove storage meteorite:runtime overlap
