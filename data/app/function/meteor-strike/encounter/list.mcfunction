execute in minecraft:overworld positioned 0.0 0.0 0.0 unless entity @e[type=minecraft:marker,tag=meteorite.encounter,distance=..0.01] run tellraw @s {text:"No persistent meteorite encounters.",color:"gray"}
tag @s add meteorite.inspect
execute in minecraft:overworld positioned 0.0 0.0 0.0 as @e[type=minecraft:marker,tag=meteorite.encounter,distance=..0.01] run function app:meteor-strike/encounter/list_one
tag @s remove meteorite.inspect
