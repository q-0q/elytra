# Recheck the saved cut and floor without resampling a surface players can build on.
data remove storage meteorite:runtime rejection
$execute align xz unless function app:meteor-strike/terrain/generated/$(preset)_loaded run return run function app:meteor-strike/terrain/reject_site {reason:"Some impact chunks are unloaded."}
$execute align xz unless function app:meteor-strike/terrain/generated/$(preset)/check_dry run return run function app:meteor-strike/terrain/reject_site {reason:"The crater footprint contains exposed water or lava."}
execute align xz run return run function app:meteor-strike/site/check_floor with entity @s data.meteorite.plan
