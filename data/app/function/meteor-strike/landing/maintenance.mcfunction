# An unloaded fallback display may reappear after its owner has gone.
execute in minecraft:overworld as @e[type=minecraft:block_display,tag=meteorite.flight] unless score @s elytra.id = @e[type=minecraft:marker,tag=elytraEvent,tag=meteorite.incoming,limit=1] elytra.id run kill @s
