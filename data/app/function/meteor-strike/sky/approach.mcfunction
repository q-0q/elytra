execute store result score #sky_total meteorite.state run data get entity @s data.meteorite.flight_total_ticks 1
scoreboard players operation #sky_total meteorite.state -= #sky_flight_ticks meteorite.state
execute unless score #sky_total meteorite.state matches 1.. run return 0
scoreboard players set #sky_height meteorite.state 300000
scoreboard players operation #sky_height meteorite.state *= #sky_until_flight meteorite.state
scoreboard players operation #sky_height meteorite.state /= #sky_total meteorite.state
execute store result entity @s data.meteorite.flight.offset double 0.001 run scoreboard players get #sky_height meteorite.state
function app:meteor-strike/sky/place with entity @s data.meteorite.flight
