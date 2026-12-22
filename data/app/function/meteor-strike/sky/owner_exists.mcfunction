execute in minecraft:overworld positioned 0.0 0.0 0.0 as @e[type=minecraft:marker,tag=meteorite.incoming,tag=meteorite.sky.incoming,distance=..0.01,scores={meteorite.phase=3}] if score @s elytra.id = #lookup mobs.state run return 1
return 0
