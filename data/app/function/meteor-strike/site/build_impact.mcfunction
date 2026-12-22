# Build from the same surface and floor that passed preflight.
$execute positioned ~0.5 $(impact_y) ~0.5 run function app:meteor-strike/landing/impact
data modify storage meteorite:runtime site set from entity @s data.meteorite.plan
$execute positioned ~ $(impact_y) ~ run function app:meteor-strike/site/build with entity @s data.meteorite
execute unless data entity @s data.meteorite.core run function app:meteor-strike/terrain/reject_site {reason:"The crater built, but the core placement failed."}
execute unless data entity @s data.meteorite.core run return run function app:meteor-strike/cancel
$execute positioned ~0.5 $(impact_y) ~0.5 positioned ~ ~$(floor) ~ positioned ~ ~1 ~ store result score #defender_requested meteorite.state run function app:meteor-strike/site/spawn_at_post with entity @s data.meteorite
execute unless score #defender_requested meteorite.state matches 1 run function app:meteor-strike/terrain/reject_site {reason:"The crater and core built, but the defender spawn request failed."}
execute unless score #defender_requested meteorite.state matches 1 run return run function app:meteor-strike/cancel
return run function app:meteor-strike/encounter/handoff
