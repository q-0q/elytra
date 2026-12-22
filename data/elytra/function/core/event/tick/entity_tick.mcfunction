# read the name of the context entity's tick function from
# its NBT data, write it to storage, then dispatch it.
data modify storage elytra:call payload set value {}
data modify storage elytra:call payload.fn set from entity @s data.tick
function elytra:core/dispatch with storage elytra:call payload


# handle duration and event timeout. decrement duration scoreboard objective
# for the context entity. if its duration is then 0, call elytra:core/event/end/end 
# with the entity as context, and then kill it.
scoreboard players remove @s duration 1
execute as @s[scores={duration=0}] run function elytra:core/event/end/end 
execute as @s[scores={duration=0}] run kill @s