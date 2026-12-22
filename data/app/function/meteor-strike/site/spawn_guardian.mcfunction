# Check the mite separately because its footprint is smaller.
execute unless block ~ ~-1 ~ #app:meteor-strike/floor_support run return 0
execute unless block ~ ~ ~ minecraft:air run return 0
execute unless block ~ ~1 ~ minecraft:air run return 0
execute if data entity @s data.meteorite{preset:"small"} run return run function app:mobs/spawn {type:"rift_mite_purple",level:1}
execute unless function app:meteor-strike/site/clear_post run return 0
return run function app:mobs/spawn {type:"meteor_guardian",level:1}
