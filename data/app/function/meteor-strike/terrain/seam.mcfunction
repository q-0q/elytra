# Inlay the fracture flush with the floor.
$execute if block ~ ~-1 ~ minecraft:smooth_basalt run return run setblock ~ ~-1 ~ minecraft:$(block)
$execute if block ~ ~-1 ~ #app:meteor-strike/ground run setblock ~ ~-1 ~ minecraft:$(block)
