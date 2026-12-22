# Reset only the designated bridge; wait if its chunk is unloaded.
execute unless data storage mobs:config bridge run return 0
scoreboard players set #bridge_ok mobs.state 0
execute store result score #bridge_ok mobs.state run function app:mobs/bridge/check with storage mobs:config bridge
execute unless score #bridge_ok mobs.state matches 1 run return 0
function app:mobs/bridge/reset with storage mobs:config bridge
data remove storage mobs:runtime pending
scoreboard players set #pending mobs.state 0
