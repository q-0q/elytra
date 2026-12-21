# Launch with tick, end and duration (ticks), as before.
# Optionally stage setup, cancel and location in storage elytra:call options.
# Options are consumed once. Setup returns 1 to accept or 0 to reject.
# Callbacks run as the controller, positioned at location when supplied.
# Cancel receives the owner ID as a macro argument, including during recovery.
data modify storage elytra:call request set value {}
execute if data storage elytra:call options run data modify storage elytra:call request set from storage elytra:call options
data remove storage elytra:call options
$data merge storage elytra:call {launch:{tick:"$(tick)",end:"$(end)",duration:$(duration)}}
data modify storage elytra:call request merge from storage elytra:call launch
data remove storage elytra:call launch
execute in minecraft:overworld unless loaded 0 0 0 run data remove storage elytra:call request
execute in minecraft:overworld unless loaded 0 0 0 run return 0
execute in minecraft:overworld positioned 0.0 0.0 0.0 store result score #started elytra.setup summon minecraft:marker run function elytra:core/event/start/initialize with storage elytra:call request
data remove storage elytra:call request
return run scoreboard players get #started elytra.setup
