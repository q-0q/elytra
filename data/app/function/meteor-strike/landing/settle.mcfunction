# The landing lease is already released. Cosmetic time expires even if terrain unloads.
execute unless data entity @s data.meteorite.impact run return 0
execute if score @s meteorite.fx matches 60.. run return 0
scoreboard players add @s meteorite.fx 1
function app:meteor-strike/landing/settle_at with entity @s data.meteorite.impact
execute if data entity @s data.meteorite{preset:"small"} if score @s meteorite.fx matches 30 run function app:meteor-strike/landing/effects/reveal with entity @s data.meteorite.core
execute if data entity @s data.meteorite{preset:"medium"} if score @s meteorite.fx matches 60 run function app:meteor-strike/landing/effects/reveal with entity @s data.meteorite.core
