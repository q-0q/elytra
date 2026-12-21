# Keep the marker provisional until setup accepts the launch.
data modify entity @s data set from storage elytra:call request
$scoreboard players set @s duration $(duration)
execute unless score @s duration matches 1.. run return run function elytra:core/event/stop
scoreboard players add #round elytra.state 1
scoreboard players operation @s elytra.id = #round elytra.state
execute store result entity @s data.id int 1 run scoreboard players get @s elytra.id
scoreboard players set @s elytra.setup 1
execute if data entity @s data.setup store result score @s elytra.setup run function elytra:core/event/run {action:"setup"}
execute unless score @s elytra.setup matches 1 run return run function elytra:core/event/stop
function elytra:core/event/live/register
tag @s add elytraEvent
return 1
