execute if data entity @s data.meteorite{preset:"small"} if score @s meteorite.fx matches 1 run function app:meteor-strike/landing/effects/shockwave {r:2}
execute if data entity @s data.meteorite{preset:"small"} if score @s meteorite.fx matches 3 run function app:meteor-strike/landing/effects/shockwave {r:4}
execute if data entity @s data.meteorite{preset:"small"} if score @s meteorite.fx matches 5 run function app:meteor-strike/landing/effects/shockwave {r:6}
execute if data entity @s data.meteorite{preset:"small"} if score @s meteorite.fx matches 7 run function app:meteor-strike/landing/effects/shockwave {r:9}
execute if data entity @s data.meteorite{preset:"medium"} if score @s meteorite.fx matches 1 run function app:meteor-strike/landing/effects/shockwave {r:4}
execute if data entity @s data.meteorite{preset:"medium"} if score @s meteorite.fx matches 5 run function app:meteor-strike/landing/effects/shockwave {r:8}
execute if data entity @s data.meteorite{preset:"medium"} if score @s meteorite.fx matches 9 run function app:meteor-strike/landing/effects/shockwave {r:13}
execute if data entity @s data.meteorite{preset:"medium"} if score @s meteorite.fx matches 13 run function app:meteor-strike/landing/effects/shockwave {r:19}
execute if data entity @s data.meteorite{preset:"medium"} if score @s meteorite.fx matches 17 run function app:meteor-strike/landing/effects/shockwave {r:25}
execute if data entity @s data.meteorite{preset:"medium"} if score @s meteorite.fx matches 21 run function app:meteor-strike/landing/effects/shockwave {r:32}
execute if score @s meteorite.fx matches 1..18 run particle minecraft:cloud ~ ~-1 ~ 3 1.1 3 0.04 10 force @a[distance=..96]
execute if data entity @s data.meteorite{preset:"medium"} if score @s meteorite.fx matches 12 run function app:meteor-strike/landing/effects/shrapnel
execute if data entity @s data.meteorite{preset:"medium"} if score @s meteorite.fx matches 19..42 run particle minecraft:ash ~ ~-2 ~ 5 2 5 0.01 15 force @a[distance=..96]
