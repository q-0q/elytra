$execute in minecraft:overworld positioned 0.0 0.0 0.0 run kill @e[type=minecraft:marker,tag=meteorite.incoming,distance=..0.01,scores={elytra.id=$(id)}]
$function app:meteor-strike/cleanup {id:$(id)}
data remove storage meteorite:runtime incoming
