# Operator: /function app:meteor-strike/encounter/retire {id:123}
$execute in minecraft:overworld positioned 0.0 0.0 0.0 as @e[type=minecraft:marker,tag=meteorite.encounter,distance=..0.01,scores={elytra.id=$(id)}] run function app:meteor-strike/encounter/remove
