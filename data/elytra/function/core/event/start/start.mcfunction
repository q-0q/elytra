$summon minecraft:marker 0 0 0 {Tags:["elytraEvent", "newElytraEvent"],data:{tick:"$(tick)", end:"$(end)"}}
$execute as @e[tag=newElytraEvent] run scoreboard players set @s duration $(duration)
tag @e[tag=newElytraEvent] remove newElytraEvent