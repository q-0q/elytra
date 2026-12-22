data remove storage meteorite:runtime incoming
tag @s remove meteorite.sky.incoming
scoreboard players set @s meteorite.phase 4
tag @s add meteorite.current
function app:meteor-strike/site/impact_at_site with entity @s data.location
tag @s remove meteorite.current
# Keep landed ownership on success. An incomplete impact still cleans up its own ID.
execute if score @s meteorite.phase matches 4 run function app:meteor-strike/cleanup with entity @s data
