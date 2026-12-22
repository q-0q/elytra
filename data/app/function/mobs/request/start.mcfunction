# Shared, synchronous command-block request. Callers validate phase and ownership.
execute unless dimension minecraft:overworld run return 0
execute unless loaded ~ ~ ~ run return 0
execute unless score #pending mobs.state matches 0 run return 0
execute unless data storage mobs:config bridge run return 0
scoreboard players set #bridge_ok mobs.state 0
execute store result score #bridge_ok mobs.state run function app:mobs/bridge/check with storage mobs:config bridge
execute unless score #bridge_ok mobs.state matches 1 run return 0
$scoreboard players set #level mobs.state $(level)
execute unless score #level mobs.state matches 1..1000 run return 0
$data modify storage mobs:runtime pending set value {type:"$(type)",level:$(level)}
data modify storage mobs:runtime pending.mythic set from storage mobs:runtime pending.type
execute if data storage mobs:runtime pending{type:"meteor_guardian"} run data modify storage mobs:runtime pending.mythic set value "meteor_guardian_roaming"
scoreboard players operation #owner mobs.state = @s elytra.id
execute summon minecraft:marker run function app:mobs/request/coordinates
data modify storage mobs:runtime pending.bx set from storage mobs:config bridge.x
data modify storage mobs:runtime pending.by set from storage mobs:config bridge.y
data modify storage mobs:runtime pending.bz set from storage mobs:config bridge.z
data modify storage mobs:runtime pending.world set from storage mobs:config bridge.world
scoreboard players set #age mobs.state 0
scoreboard players set #pending mobs.state 1
function app:mobs/bridge/reset with storage mobs:config bridge
scoreboard players set #sent mobs.state 0
execute store success score #sent mobs.state run function app:mobs/bridge/activate with storage mobs:runtime pending
execute unless score #sent mobs.state matches 1 run scoreboard players set #pending mobs.state 2
execute unless score #sent mobs.state matches 1 run return 0
return 1
