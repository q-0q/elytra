# A cancellation callback receives its owner ID, even when called during recovery.
data modify storage elytra:call payload set value {}
data modify storage elytra:call payload.fn set from entity @s data.cancel
data modify storage elytra:call payload.id set from entity @s data.id
return run function elytra:core/dispatch with storage elytra:call payload
