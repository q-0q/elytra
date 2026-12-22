# Exact site ID, including a request that has not yet bound its actual mob UUID.
$execute if score #pending mobs.state matches 1 if score #owner mobs.state matches $(id) run scoreboard players set #pending mobs.state 2
$execute if score #pending mobs.state matches 2 if score #owner mobs.state matches $(id) run function app:mobs/request/clear
$execute in minecraft:overworld as @e[tag=mob.owned,scores={elytra.id=$(id)}] run function app:mobs/remove
