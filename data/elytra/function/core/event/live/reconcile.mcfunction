execute in minecraft:overworld unless loaded 0 0 0 run return 0
execute unless data storage elytra:runtime live[0] run return 0
data modify storage elytra:runtime scan set from storage elytra:runtime live
function elytra:core/event/live/scan
