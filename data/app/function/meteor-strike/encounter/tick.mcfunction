# Only loaded core terrain can complete a site; patrol checks its own loaded origin.
scoreboard players set #core_removed meteorite.state 0
execute store result score #core_removed meteorite.state run function app:meteor-strike/site/core_removed with entity @s data.meteorite.core
execute if score #core_removed meteorite.state matches 1 run return run function app:meteor-strike/encounter/complete
function app:meteor-strike/landing/settle
execute if data entity @s data.meteorite.edge run function app:meteor-strike/site/patrol_origin with entity @s data.meteorite.core
