# Sample the exact Guardian every four ticks. Positive Minecraft yaw turns right.
execute unless entity @s[tag=mob.type.meteor_guardian] run return 0
execute store result score #yaw mobs.state run data get entity @s Rotation[0] 1
scoreboard players operation #delta mobs.state = #yaw mobs.state
execute unless score @s mob.yaw = @s mob.yaw run scoreboard players operation @s mob.yaw = #yaw mobs.state
function app:mobs/sample_crawl
scoreboard players operation #delta mobs.state -= @s mob.yaw
scoreboard players operation @s mob.yaw = #yaw mobs.state
execute if score #delta mobs.state matches 181.. run scoreboard players remove #delta mobs.state 360
execute if score #delta mobs.state matches ..-181 run scoreboard players add #delta mobs.state 360
# Hold each direction for three samples. Reevaluate after 12 ticks without restarting the loop.
scoreboard players add @s mob.turn 0
execute if score @s mob.turn matches 1.. run scoreboard players remove @s mob.turn 1
execute if score @s mob.turn matches 0 run function app:mobs/choose_turn
