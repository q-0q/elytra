# At pre-excavation surface. Capture it before the synchronous crater function.
execute summon minecraft:marker run function app:meteor-strike/landing/save_impact
function app:meteor-strike/landing/cleanup with entity @s data
particle minecraft:flash{color:-1} ~ ~0.4 ~ 0 0 0 0 1 force @a[distance=..96]
particle minecraft:explosion ~ ~0.5 ~ 1 0.6 1 0 4 force @a[distance=..96]
playsound minecraft:entity.generic.explode master @a[distance=..96] ~ ~ ~ 3 0.75 0
playsound minecraft:block.amethyst_block.break master @a[distance=..96] ~ ~ ~ 2 0.65 0
function app:meteor-strike/landing/effects/shrapnel
execute if data entity @s data.meteorite{preset:"medium"} run function app:meteor-strike/landing/effects/heavy
