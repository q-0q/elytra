# Use the shared countdown to drift 300 blocks and shrink to half size during flight.
$execute unless entity @e[type=minecraft:armor_stand,tag=mob.type.meteorite_sky_carrier,scores={elytra.id=$(id)}] run return 0
$scoreboard players set #sky_flight_ticks meteorite.state $(ticks)
scoreboard players operation #sky_until_flight meteorite.state = @s duration
scoreboard players operation #sky_until_flight meteorite.state -= #sky_flight_ticks meteorite.state
execute if score #sky_until_flight meteorite.state matches 0.. run function app:meteor-strike/sky/approach
execute if score #sky_until_flight meteorite.state matches 0.. run return 1
scoreboard players set #sky_scale meteorite.state 500
scoreboard players operation #sky_scale meteorite.state *= @s duration
scoreboard players operation #sky_scale meteorite.state /= #sky_flight_ticks meteorite.state
scoreboard players add #sky_scale meteorite.state 500
execute store result entity @s data.meteorite.flight.scale double 0.001 run scoreboard players get #sky_scale meteorite.state
function app:meteor-strike/sky/apply_scale with entity @s data.meteorite.flight
return 1
