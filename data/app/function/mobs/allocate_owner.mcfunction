scoreboard players add #round elytra.state 1
scoreboard players operation @s elytra.id = #round elytra.state
execute store result entity @s data.id int 1 run scoreboard players get @s elytra.id
