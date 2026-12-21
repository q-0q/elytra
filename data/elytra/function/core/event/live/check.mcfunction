$execute unless data storage elytra:runtime live[{id:$(id)}] run return 0
$execute in minecraft:overworld positioned 0.0 0.0 0.0 as @e[type=minecraft:marker,tag=elytraEvent,distance=..0.01,scores={elytra.id=$(id),duration=1..}] if data entity @s data{id:$(id)} if data entity @s data.tick if data entity @s data.end if function elytra:core/event/live/check_context run return 1
$execute in minecraft:overworld positioned 0.0 0.0 0.0 run kill @e[type=minecraft:marker,tag=elytraEvent,distance=..0.01,scores={elytra.id=$(id)}]
function elytra:core/event/live/release with storage elytra:runtime checked
function elytra:core/event/live/recover
