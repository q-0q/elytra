# Keep the existing owner value so defenders and operator IDs remain valid.
function app:meteor-strike/migration/owner
execute unless score @s elytra.id matches 1.. store result score @s elytra.id run data get entity @s data.em.id
execute unless score @s elytra.id matches 1.. run return 0
execute store result entity @s data.id int 1 run scoreboard players get @s elytra.id
scoreboard players operation #round elytra.state > @s elytra.id
data modify entity @s data.location set from entity @s data.em.location
execute if score @s em.radius matches 0.. run scoreboard players operation @s meteorite.radius = @s em.radius
execute if score @s em.fx matches 0.. run scoreboard players operation @s meteorite.fx = @s em.fx
