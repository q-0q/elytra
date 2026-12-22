# Synchronous lookup by #lookup mobs.state. The hub is always loaded.
execute in minecraft:overworld positioned 0.0 0.0 0.0 as @e[type=minecraft:marker,tag=meteorite.encounter,distance=..0.01] if score @s elytra.id = #lookup mobs.state run return 1
execute in minecraft:overworld positioned 0.0 0.0 0.0 as @e[type=minecraft:marker,tag=elytraEvent,tag=meteorite.incoming,distance=..0.01,scores={meteorite.phase=4}] if score @s elytra.id = #lookup mobs.state run return 1
execute in minecraft:overworld positioned 0.0 0.0 0.0 as @e[type=minecraft:marker,tag=elytraEvent,tag=incursion.controller,distance=..0.01] if score @s elytra.id = #lookup mobs.state run return 1
return 0
