$execute if data storage meteorite:runtime incoming{id:$(id)} run return 1
$execute in minecraft:overworld positioned 0.0 0.0 0.0 as @e[type=minecraft:marker,tag=elytraEvent,tag=meteorite.incoming,distance=..0.01,scores={elytra.id=$(id)}] run return run function app:meteor-strike/migration/register
return 0
