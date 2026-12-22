# Scale the original acceleration profile to the planned vertical distance.
$scoreboard players set #flight_speed meteorite.state $(speed)
scoreboard players operation #flight_speed meteorite.state *= #flight_height meteorite.state
scoreboard players operation #flight_speed meteorite.state /= #old_height meteorite.state
$execute store result entity @s data.meteorite.flight.$(phase).dy double -0.001 run scoreboard players get #flight_speed meteorite.state
