execute in minecraft:overworld run forceload add 0 0
scoreboard objectives add duration dummy
scoreboard objectives add elytra.setup dummy
tellraw @a {text:"Elytra loaded.",color:"green"}
# Preserve the shared owner counter so existing landed meteors cannot collide with new IDs.
scoreboard objectives add elytra.state dummy
scoreboard objectives add elytra.id dummy
scoreboard players add #round elytra.state 0
execute unless data storage elytra:runtime live run data modify storage elytra:runtime live set value []
