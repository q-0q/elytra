# Snapshot the launch height and three descent speeds on the incoming controller.
execute store result score #flight_surface meteorite.state run data get entity @s data.meteorite.plan.impact_y
execute if data entity @s data.meteorite{preset:"medium"} run return run function app:meteor-strike/landing/plan {height:70,ticks:100,dx:-0.18,slow:300,fast:750,final:1400,turn:1}
return run function app:meteor-strike/landing/plan {height:45,ticks:60,dx:-0.133333,slow:350,fast:650,final:1250,turn:3}
