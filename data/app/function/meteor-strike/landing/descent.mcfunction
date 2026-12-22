# Both presets use Elytra's remaining ticks for descent and fallback cues.
execute if data entity @s data.meteorite{preset:"medium"} if score @s duration matches 100 align xz positioned ~0.5 ~ ~0.5 run function app:meteor-strike/landing/start_medium with entity @s data.meteorite.flight
execute if data entity @s data.meteorite{preset:"small"} if score @s duration matches 60 align xz positioned ~0.5 ~ ~0.5 run function app:meteor-strike/landing/start_small with entity @s data.meteorite.flight
scoreboard players operation #landing_owner meteorite.state = @s elytra.id
execute if data entity @s data.meteorite{preset:"medium"} if score @s duration matches 61..100 run function app:meteor-strike/landing/move with entity @s data.meteorite.flight.slow
execute if data entity @s data.meteorite{preset:"medium"} if score @s duration matches 21..60 run function app:meteor-strike/landing/move with entity @s data.meteorite.flight.fast
execute if data entity @s data.meteorite{preset:"small"} if score @s duration matches 41..60 run function app:meteor-strike/landing/move with entity @s data.meteorite.flight.slow
execute if data entity @s data.meteorite{preset:"small"} if score @s duration matches 21..40 run function app:meteor-strike/landing/move with entity @s data.meteorite.flight.fast
execute if score @s duration matches 1..20 run function app:meteor-strike/landing/move with entity @s data.meteorite.flight.final
execute if score @s duration matches 20 run playsound minecraft:entity.firework_rocket.launch master @a[distance=..96] ~ ~ ~ 2 0.5 0
