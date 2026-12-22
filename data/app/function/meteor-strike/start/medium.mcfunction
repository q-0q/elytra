execute unless entity @s[type=minecraft:player] run return 0
execute at @s run return run function app:meteor-strike/launch {preset:"medium",duration:200,radius:42}
