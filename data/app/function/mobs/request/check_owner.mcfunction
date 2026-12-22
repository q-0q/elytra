# Pending callbacks are valid under either the landing controller or its successor.
scoreboard players operation #lookup mobs.state = #owner mobs.state
execute if data storage mobs:runtime pending{type:"meteorite_sky_carrier"} run return run function app:meteor-strike/sky/owner_exists
return run function app:mobs/owner_exists
