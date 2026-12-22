# Inputs: integer command-block coordinates, Bukkit world name. No block is placed.
execute if score #pending mobs.state matches 1.. run return 0
execute if entity @e[type=minecraft:marker,tag=meteorite.incoming] run return 0
$execute in minecraft:overworld unless loaded $(x) $(y) $(z) run return 0
$execute in minecraft:overworld unless block $(x) $(y) $(z) minecraft:command_block run return run tellraw @s {text:"Place an unused impulse command block at the specified coordinates first.",color:"red"}
$data modify storage mobs:config bridge set value {x:$(x),y:$(y),z:$(z),world:"$(world)"}
function app:mobs/bridge/reset with storage mobs:config bridge
tellraw @s {text:"Mob bridge configured.",color:"green"}
