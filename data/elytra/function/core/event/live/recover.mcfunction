# Recovery has no controller executor. The callback receives the recorded owner ID.
execute unless data storage elytra:runtime checked.fn run return 0
data modify storage elytra:call payload set from storage elytra:runtime checked
execute if data storage elytra:runtime checked.location run return run function elytra:core/event/live/recover_at_arena with storage elytra:runtime checked.location
execute in minecraft:overworld positioned 0.0 0.0 0.0 run return run function elytra:core/dispatch with storage elytra:call payload
