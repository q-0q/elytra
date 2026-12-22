# Preserve the old high-water mark even before the management chunk loads.
execute if score #round em.state matches 1.. run scoreboard players operation #round elytra.state > #round em.state
execute in minecraft:overworld unless loaded 0 0 0 run return 0
execute in minecraft:overworld positioned 0.0 0.0 0.0 as @e[type=minecraft:marker,tag=meteorite.encounter,distance=..0.01] unless data entity @s data.id run function app:meteor-strike/migration/encounter
execute in minecraft:overworld positioned 0.0 0.0 0.0 as @e[type=minecraft:marker,tag=elytraEvent,tag=meteorite.incoming,distance=..0.01] unless score @s meteorite.phase matches 1.. run function app:meteor-strike/migration/controller
execute unless data storage meteorite:runtime incoming run data modify storage meteorite:runtime incoming.id set from storage elytra:runtime live[{kind:"meteor-strike"}].id
execute unless data storage meteorite:runtime incoming in minecraft:overworld positioned 0.0 0.0 0.0 run data modify storage meteorite:runtime incoming.id set from entity @e[type=minecraft:marker,tag=elytraEvent,tag=meteorite.incoming,distance=..0.01,limit=1] data.id
data remove storage elytra:runtime live[{kind:"meteor-strike"}]
execute if score #live.4 em.state matches 1.. run function app:meteor-strike/migration/adopt_flight
scoreboard players set #migrate_hub meteorite.state 0
