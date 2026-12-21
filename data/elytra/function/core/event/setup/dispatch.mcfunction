data modify storage elytra:call payload set value {}
data modify storage elytra:call payload.fn set from entity @s data.setup
return run function elytra:core/dispatch with storage elytra:call payload
