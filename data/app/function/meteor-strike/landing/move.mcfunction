# All pieces share one origin and turn together; only the central piece emits trail.
$execute as @e[tag=meteorite.flight] if score @s elytra.id = #landing_owner meteorite.state at @s run tp @s ~$(dx) ~$(dy) ~ ~$(turn) ~
execute as @e[tag=meteorite.flight,tag=meteorite.trail] if score @s elytra.id = #landing_owner meteorite.state at @s run function app:meteor-strike/landing/effects/trail
