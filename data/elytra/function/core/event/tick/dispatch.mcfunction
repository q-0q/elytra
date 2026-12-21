# read the name of the context entity's tick function from
# its NBT data, write it to storage, then dispatch it.
data modify storage elytra:call payload set value {}
data modify storage elytra:call payload.fn set from entity @s data.tick
function elytra:core/dispatch with storage elytra:call payload


scoreboard players remove @s duration 1
execute if score @s duration matches ..0 run function elytra:core/event/end/finish
