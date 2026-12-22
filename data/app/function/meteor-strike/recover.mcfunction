# A loaded hub makes a missing timer authoritative, including after Elytra clear.
$execute in minecraft:overworld positioned 0.0 0.0 0.0 if entity @e[type=minecraft:marker,tag=elytraEvent,tag=meteorite.incoming,distance=..0.01,scores={elytra.id=$(id),duration=1..}] run return 0
$function app:meteor-strike/abort {id:$(id)}
