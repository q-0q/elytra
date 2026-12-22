# Read-only terrain probe at the candidate Overworld X/Z; independent of the executor.
# Returns 1 and publishes a temporary plan in meteorite:runtime site. Consume it synchronously.
data remove storage meteorite:runtime site
data remove storage meteorite:runtime rejection
execute unless dimension minecraft:overworld run return run function app:meteor-strike/terrain/reject_site {reason:"Meteor Strike requires the Overworld."}
execute unless loaded ~ ~ ~ run return run function app:meteor-strike/terrain/reject_site {reason:"The candidate center chunk is unloaded."}
$execute align xz unless function app:meteor-strike/terrain/generated/$(preset)_loaded run return run function app:meteor-strike/terrain/reject_site {reason:"Some impact chunks are unloaded."}
$execute store result score #site_ok meteorite.state align xz positioned over motion_blocking_no_leaves run function app:meteor-strike/site/plan {preset:"$(preset)"}
execute if score #site_ok meteorite.state matches 1 run return 1
data remove storage meteorite:runtime site
execute unless data storage meteorite:runtime rejection run return run function app:meteor-strike/terrain/reject_site {reason:"Could not resolve the impact surface at the candidate coordinates."}
return 0
