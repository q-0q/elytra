# Remove flight effects for this owner. The defender belongs to the landed encounter.
$execute in minecraft:overworld run kill @e[type=minecraft:block_display,tag=meteorite.flight,scores={elytra.id=$(id)}]
$execute in minecraft:overworld as @e[type=minecraft:armor_stand,tag=mob.type.meteorite_sky_carrier,scores={elytra.id=$(id)}] run function app:mobs/remove
