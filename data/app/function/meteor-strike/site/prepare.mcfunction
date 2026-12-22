# At the requested site as a provisional Elytra controller.
execute store result score #launch_bridge meteorite.state run function app:meteor-strike/check_bridge
execute unless score #launch_bridge meteorite.state matches 1 run function app:meteor-strike/terrain/reject_site {reason:"Configure the Meteor Strike mob bridge first."}
execute unless score #launch_bridge meteorite.state matches 1 run return 0
data modify entity @s data.meteorite set value {}
data modify entity @s data.meteorite.preset set from entity @s data.preset
execute store result score @s meteorite.radius run data get entity @s data.radius
execute store result score #launch_site meteorite.state run function app:meteor-strike/site/check with entity @s data.meteorite
execute unless score #launch_site meteorite.state matches 1 run return 0
execute store result score #launch_overlap meteorite.state run function app:meteor-strike/encounter/overlap
execute if score #launch_overlap meteorite.state matches 1 run function app:meteor-strike/terrain/reject_site {reason:"The site overlaps a landed meteor."}
execute if score #launch_overlap meteorite.state matches 1 run return 0
tag @s add meteorite.incoming
scoreboard players set @s meteorite.phase 3
execute if data entity @s data.meteorite{preset:"medium"} run data modify entity @s data.meteorite merge value {post:10,edge:14,span:28}
execute if data entity @s data.meteorite{preset:"small"} run data modify entity @s data.meteorite.post set value 3
execute store result entity @s data.meteorite.flight_total_ticks int 1 run scoreboard players get @s duration
data modify entity @s data.meteorite.plan set from storage meteorite:runtime site
tag @s add meteorite.sky.incoming
function app:meteor-strike/landing/plan_at_surface
execute if data entity @s data.meteorite{preset:"medium"} positioned ~18 ~ ~ run function app:meteor-strike/sky/request with entity @s data.meteorite.flight
execute if data entity @s data.meteorite{preset:"small"} positioned ~8 ~ ~ run function app:meteor-strike/sky/request with entity @s data.meteorite.flight
tellraw @a[distance=..64] {text:"Meteor incoming. The orange outline marks the crater.",color:"gold"}
function app:meteor-strike/render_hotzone
return 1
