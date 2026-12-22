# At the aligned impact surface used by the generated crater.
$execute unless function app:meteor-strike/terrain/generated/$(preset)/check run return 0
scoreboard players reset #flight_surface meteorite.state
execute summon minecraft:marker run function app:meteor-strike/landing/read_surface
execute unless score #flight_surface meteorite.state matches -64..320 run return run function app:meteor-strike/terrain/reject_site {reason:"Could not measure the impact surface."}
# The vegetation pass spans 48 blocks above and below the impact surface.
execute unless score #flight_surface meteorite.state matches -16..271 run return run function app:meteor-strike/terrain/reject_site {reason:"The impact footprint extends beyond build height."}
execute store result storage meteorite:runtime site.impact_y int 1 run scoreboard players get #flight_surface meteorite.state
$data modify storage meteorite:runtime site.preset set value "$(preset)"
return 1
