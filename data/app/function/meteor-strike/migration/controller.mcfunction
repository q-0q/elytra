execute unless score @s elytra.id matches 1.. run function app:meteor-strike/migration/owner
execute unless data entity @s data.id if score @s elytra.id matches 1.. store result entity @s data.id int 1 run scoreboard players get @s elytra.id
execute if score @s elytra.id matches 1.. run scoreboard players operation #round elytra.state > @s elytra.id
execute unless data entity @s data.location run data modify entity @s data.location set from entity @s data.em.location
execute if score @s em.radius matches 0.. run scoreboard players operation @s meteorite.radius = @s em.radius
execute if score @s em.phase matches 1.. run scoreboard players operation @s meteorite.phase = @s em.phase
execute unless data entity @s data.meteorite.flight_total_ticks if score @s em.countdown matches 1.. store result entity @s data.meteorite.flight_total_ticks int 20 run scoreboard players get @s em.countdown
