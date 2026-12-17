# Reset call payload
data modify storage example:call payload set value {}

# Read the bound function path from the entity's custom NBT
data modify storage example:call payload.fn set from entity @s data.fn

# Copy entity-specific emitter data and live entity values
data modify storage example:call payload.parameter set from entity @s data.parameter
execute store result storage example:call payload.x int 1 run data get entity @s Pos[0]

# Pass storage into the macro dispatcher
function example:dispatch_event with storage example:call payload