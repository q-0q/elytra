execute in minecraft:overworld unless loaded 0 0 0 run return 0
execute if data storage meteorite:runtime incoming run function app:meteor-strike/recover with storage meteorite:runtime incoming
function app:meteor-strike/landing/maintenance
execute in minecraft:overworld positioned 0.0 0.0 0.0 as @e[type=minecraft:marker,tag=meteorite.encounter,distance=..0.01] run function app:meteor-strike/encounter/tick
