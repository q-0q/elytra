execute unless data storage elytra:runtime scan[0] run return 0
data modify storage elytra:runtime checked set from storage elytra:runtime scan[0]
data remove storage elytra:runtime scan[0]
function elytra:core/event/live/check with storage elytra:runtime checked
function elytra:core/event/live/scan
