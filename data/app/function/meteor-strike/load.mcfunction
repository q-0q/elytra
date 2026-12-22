execute in minecraft:overworld run forceload add 0 0
scoreboard objectives add meteorite.state dummy
scoreboard objectives add meteorite.phase dummy
scoreboard objectives add meteorite.radius dummy
scoreboard objectives add meteorite.fx dummy
scoreboard players set #second meteorite.state 20
scoreboard players set #outline_interval meteorite.state 5
scoreboard players set #migrate_hub meteorite.state 1
function app:meteor-strike/migration/hub
