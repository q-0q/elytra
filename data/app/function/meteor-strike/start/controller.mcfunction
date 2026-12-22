# Prepare an app controller, then publish it using Qoq's native timer fields.
$scoreboard players set @s duration $(duration)
execute unless score @s duration matches 1.. run return run function app:meteor-strike/start/reject
data modify entity @s data set from storage meteorite:runtime launch
function app:mobs/allocate_owner
execute unless function app:meteor-strike/setup run return run function app:meteor-strike/start/reject
data merge entity @s {data:{tick:"app:meteor-strike/tick",end:"app:meteor-strike/end"}}
function app:meteor-strike/migration/register
tag @s add elytraEvent
return 1
