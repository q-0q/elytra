# Recheck the approved footprint before effects or block edits.
execute unless data entity @s data.meteorite.plan run function app:meteor-strike/terrain/reject_site {reason:"The incoming flight has no saved site plan."}
execute unless data entity @s data.meteorite.plan run return run function app:meteor-strike/cancel
# Preserve Small flights launched before the preset was copied into their plan.
data modify entity @s data.meteorite.plan.preset set from entity @s data.meteorite.preset
execute unless data entity @s data.meteorite.post run data modify entity @s data.meteorite.post set value 3
execute store result score #site_recheck meteorite.state run function app:meteor-strike/site/recheck with entity @s data.meteorite.plan
execute unless score #site_recheck meteorite.state matches 1 run return run function app:meteor-strike/cancel
execute unless score #pending mobs.state matches 0 run function app:meteor-strike/terrain/reject_site {reason:"The mob bridge still has a pending spawn request."}
execute unless score #pending mobs.state matches 0 run return run function app:meteor-strike/cancel
execute store result score #impact_bridge meteorite.state run function app:meteor-strike/check_bridge
execute unless score #impact_bridge meteorite.state matches 1 run function app:meteor-strike/terrain/reject_site {reason:"The mob bridge is unavailable at impact."}
execute unless score #impact_bridge meteorite.state matches 1 run return run function app:meteor-strike/cancel
execute align xz run function app:meteor-strike/site/build_impact with entity @s data.meteorite.plan
