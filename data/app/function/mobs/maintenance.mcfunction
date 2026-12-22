# Cancel timed-out requests; remove stale creatures without credit.
execute if score #pending mobs.state matches 1 run scoreboard players add #age mobs.state 1
execute if score #pending mobs.state matches 1 if score #age mobs.state matches 40.. run scoreboard players set #pending mobs.state 2
execute if score #pending mobs.state matches 1 unless function app:mobs/request/check_owner run scoreboard players set #pending mobs.state 2
execute if score #pending mobs.state matches 2 run function app:mobs/request/clear
execute in minecraft:overworld as @e[tag=mob.owned] run function app:mobs/check_owned
# Four-tick sampling clock for Guardian movement. Each Guardian owns its yaw and hold.
scoreboard players add #sample mobs.state 1
execute if score #sample mobs.state matches 4.. in minecraft:overworld as @e[tag=mob.owned,tag=mob.type.meteor_guardian] at @s run function app:mobs/guardian_turn
execute if score #sample mobs.state matches 4.. run scoreboard players set #sample mobs.state 0
