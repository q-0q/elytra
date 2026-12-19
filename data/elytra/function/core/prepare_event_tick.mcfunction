data modify storage elytra:call payload set value {}
data modify storage elytra:call payload.tick set from entity @s data.tick
data modify storage elytra:call payload.parameter set from entity @s data.parameter
function elytra:core/dispatch_event_tick with storage elytra:call payload