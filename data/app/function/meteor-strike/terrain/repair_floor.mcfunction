# Fill a gap only when solid ground is within eight blocks below the graded surface.
execute unless block ~ ~ ~ #app:meteor-strike/air run return 0
execute if block ~ ~-1 ~ #app:meteor-strike/floor_support run return run setblock ~ ~ ~ minecraft:smooth_basalt
execute if block ~ ~-2 ~ #app:meteor-strike/floor_support run return run fill ~ ~-1 ~ ~ ~ ~ minecraft:smooth_basalt replace #app:meteor-strike/air
execute if block ~ ~-3 ~ #app:meteor-strike/floor_support run return run fill ~ ~-2 ~ ~ ~ ~ minecraft:smooth_basalt replace #app:meteor-strike/air
execute if block ~ ~-4 ~ #app:meteor-strike/floor_support run return run fill ~ ~-3 ~ ~ ~ ~ minecraft:smooth_basalt replace #app:meteor-strike/air
execute if block ~ ~-5 ~ #app:meteor-strike/floor_support run return run fill ~ ~-4 ~ ~ ~ ~ minecraft:smooth_basalt replace #app:meteor-strike/air
execute if block ~ ~-6 ~ #app:meteor-strike/floor_support run return run fill ~ ~-5 ~ ~ ~ ~ minecraft:smooth_basalt replace #app:meteor-strike/air
execute if block ~ ~-7 ~ #app:meteor-strike/floor_support run return run fill ~ ~-6 ~ ~ ~ ~ minecraft:smooth_basalt replace #app:meteor-strike/air
execute if block ~ ~-8 ~ #app:meteor-strike/floor_support run return run fill ~ ~-7 ~ ~ ~ ~ minecraft:smooth_basalt replace #app:meteor-strike/air
return 0
