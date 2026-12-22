# PURPOSE: Request a named MythicMob at the execution position.
# CONTEXT: Active event marker as @s. Return 1 means accepted, not spawned.
execute unless entity @s[type=minecraft:marker,tag=elytraEvent] run return 0
execute unless entity @s[tag=meteorite.incoming] run return 0
execute unless score @s meteorite.phase matches 4 run return 0
$return run function app:mobs/request/start {type:"$(type)",level:$(level)}
