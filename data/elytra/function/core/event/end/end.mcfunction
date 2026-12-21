# read the name of the context entity's end function from
# its NBT data, write it to storage, then dispatch it.
data modify storage elytra:call payload set value {}
data modify storage elytra:call payload.fn set from entity @s data.end
function elytra:core/dispatch with storage elytra:call payload