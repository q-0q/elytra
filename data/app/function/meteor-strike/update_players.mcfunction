# Move the BetterModel carrier while incoming and preserve the native fallback.
execute unless score @s meteorite.phase matches 3 run return 0
execute if score @s meteorite.phase matches 3 unless data entity @s data.meteorite.flight if loaded ~ ~ ~ run function app:meteor-strike/landing/plan_at_surface
scoreboard players set #sky_rendering meteorite.state 0
execute if data entity @s data.meteorite.flight.ticks store result score #sky_rendering meteorite.state run function app:meteor-strike/sky/tick with entity @s data.meteorite.flight
execute if score @s duration matches 1..100 if loaded ~ ~ ~ run function app:meteor-strike/landing/descent
