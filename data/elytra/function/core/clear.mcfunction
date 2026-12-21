execute in minecraft:overworld as @e[type=minecraft:marker,tag=elytraEvent] at @s run function elytra:core/event/stop
tellraw @a {text:"Stopped all Elytra events.",color:"blue"}
