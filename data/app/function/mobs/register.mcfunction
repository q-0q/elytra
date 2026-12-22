# MythicMobs onSpawn callback. Run as the exact spawned creature via its UUID.
execute unless score #pending mobs.state matches 1 run return 0
execute unless entity @s[tag=!mob.owned] run return 0
execute unless dimension minecraft:overworld run return 0
$execute unless data storage mobs:runtime pending{type:"$(type)"} run return 0
execute unless function app:mobs/request/check_owner run return 0
return run function app:mobs/request/bind with storage mobs:runtime pending
