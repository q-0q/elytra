# Keep the controller executor. An arena is optional for simple events.
tag @s add elytra.current
$data modify entity @s data.action set value "$(action)"
execute if data entity @s data.location run data modify entity @s data.location.action set from entity @s data.action
execute if data entity @s data.location store result score #callback elytra.setup run function elytra:core/event/at_arena with entity @s data.location
$execute unless data entity @s data.location store result score #callback elytra.setup run function elytra:core/event/$(action)/dispatch
tag @s remove elytra.current
return run scoreboard players get #callback elytra.setup
