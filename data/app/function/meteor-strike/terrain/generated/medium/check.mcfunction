data remove storage meteorite:runtime site
execute unless function app:meteor-strike/terrain/generated/medium_loaded run return run function app:meteor-strike/terrain/reject_site {reason:"Some impact chunks are unloaded."}
execute unless function app:meteor-strike/terrain/generated/medium/check_dry run return run function app:meteor-strike/terrain/reject_site {reason:"Move the impact away from exposed water or lava."}
scoreboard players set #impact_surface meteorite.state 0
execute unless function app:meteor-strike/terrain/find_ground run return run function app:meteor-strike/terrain/reject_site {reason:"The center needs natural ground beneath the vegetation."}
execute store result storage meteorite:runtime site.surface int 1 run scoreboard players get #impact_surface meteorite.state
scoreboard players set #impact_floor_ok meteorite.state 0
execute store result score #impact_floor_ok meteorite.state run function app:meteor-strike/terrain/generated/medium/at_surface with storage meteorite:runtime site
execute unless score #impact_floor_ok meteorite.state matches 1 run return run function app:meteor-strike/terrain/reject_site {reason:"No supported floor within six blocks below the usual impact depth."}
execute store result storage meteorite:runtime site.floor int 1 run scoreboard players get #impact_surface meteorite.state
return 1
