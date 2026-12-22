scoreboard players operation #lookup mobs.state = @s elytra.id
execute unless score @s elytra.id matches 1.. run return run function app:mobs/remove
execute if entity @s[tag=mob.type.meteorite_sky_carrier] run return run function app:meteor-strike/sky/check_owned
execute unless function app:mobs/owner_exists run function app:mobs/remove
