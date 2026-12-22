# The MythicMobs callback supplies the exact carrier UUID.
execute unless data storage mobs:runtime pending{type:"meteorite_sky_carrier"} run return run kill @s
execute store result score #sky_bound mobs.state run function app:mobs/register {type:"meteorite_sky_carrier"}
execute unless score #sky_bound mobs.state matches 1 run return run kill @s
data merge entity @s {Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
tag @s add meteorite.flight
tag @s add meteorite.trail
