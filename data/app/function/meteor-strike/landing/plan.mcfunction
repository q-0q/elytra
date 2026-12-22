# Launch at Overworld cloud height, with at least 16 blocks of descent on high terrain.
scoreboard players operation #flight_y meteorite.state = #flight_surface meteorite.state
scoreboard players add #flight_y meteorite.state 16
scoreboard players set #cloud_y meteorite.state 192
scoreboard players operation #flight_y meteorite.state > #cloud_y meteorite.state
# A round already in its final descent during a reload keeps its original trajectory.
execute if score @s meteorite.phase matches 3 if score @s duration matches 1..100 run scoreboard players operation #flight_y meteorite.state = #flight_surface meteorite.state
$execute if score @s meteorite.phase matches 3 if score @s duration matches 1..100 run scoreboard players add #flight_y meteorite.state $(height)
scoreboard players operation #flight_height meteorite.state = #flight_y meteorite.state
scoreboard players operation #flight_height meteorite.state -= #flight_surface meteorite.state
$scoreboard players set #old_height meteorite.state $(height)
$data modify entity @s data.meteorite.flight set value {ticks:$(ticks),slow:{dx:$(dx),turn:$(turn)},fast:{dx:$(dx),turn:0},final:{dx:$(dx),turn:0}}
data modify entity @s data.meteorite.flight.id set from entity @s data.id
execute store result entity @s data.meteorite.flight.surface int 1 run scoreboard players get #flight_surface meteorite.state
execute store result entity @s data.meteorite.flight.start_y int 1 run scoreboard players get #flight_y meteorite.state
scoreboard players add #flight_y meteorite.state 300
execute store result entity @s data.meteorite.flight.approach_y int 1 run scoreboard players get #flight_y meteorite.state
$scoreboard players set #turn meteorite.state $(turn)
scoreboard players add #turn meteorite.state 1
execute store result entity @s data.meteorite.flight.fast.turn int 1 run scoreboard players get #turn meteorite.state
scoreboard players add #turn meteorite.state 1
execute store result entity @s data.meteorite.flight.final.turn int 1 run scoreboard players get #turn meteorite.state
$function app:meteor-strike/landing/plan_speed {phase:"slow",speed:$(slow)}
$function app:meteor-strike/landing/plan_speed {phase:"fast",speed:$(fast)}
$function app:meteor-strike/landing/plan_speed {phase:"final",speed:$(final)}
