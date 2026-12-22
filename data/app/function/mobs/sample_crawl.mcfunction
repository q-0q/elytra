# Compare horizontal travel to the preceding sampled facing.
execute store result score #x mobs.state run data get entity @s Pos[0] 64
execute store result score #z mobs.state run data get entity @s Pos[2] 64
execute unless score @s mob.prev_x = @s mob.prev_x run scoreboard players operation @s mob.prev_x = #x mobs.state
execute unless score @s mob.prev_z = @s mob.prev_z run scoreboard players operation @s mob.prev_z = #z mobs.state
scoreboard players operation #dx mobs.state = #x mobs.state
scoreboard players operation #dz mobs.state = #z mobs.state
scoreboard players operation #dx mobs.state -= @s mob.prev_x
scoreboard players operation #dz mobs.state -= @s mob.prev_z
scoreboard players operation @s mob.prev_x = #x mobs.state
scoreboard players operation @s mob.prev_z = #z mobs.state
tag @s remove mob.crawl_left
tag @s remove mob.crawl_right
# Ignore idle position jitter and discontinuities such as patrol recovery.
execute unless score #dx mobs.state matches -64..64 run return 0
execute unless score #dz mobs.state matches -64..64 run return 0
scoreboard players set #side mobs.state 0
scoreboard players set #forward mobs.state 0
scoreboard players set #negative mobs.state -1
scoreboard players operation #facing mobs.state = @s mob.yaw
execute if score #facing mobs.state matches 181.. run scoreboard players remove #facing mobs.state 360
execute if score #facing mobs.state matches ..-181 run scoreboard players add #facing mobs.state 360
execute if score #facing mobs.state matches -44..44 run scoreboard players operation #side mobs.state = #dx mobs.state
execute if score #facing mobs.state matches -44..44 run scoreboard players operation #forward mobs.state = #dz mobs.state
execute if score #facing mobs.state matches 45..134 run scoreboard players operation #side mobs.state = #dz mobs.state
execute if score #facing mobs.state matches 45..134 run scoreboard players operation #forward mobs.state = #dx mobs.state
execute if score #facing mobs.state matches -134..-45 run scoreboard players operation #side mobs.state = #dz mobs.state
execute if score #facing mobs.state matches -134..-45 run scoreboard players operation #side mobs.state *= #negative mobs.state
execute if score #facing mobs.state matches -134..-45 run scoreboard players operation #forward mobs.state = #dx mobs.state
execute unless score #facing mobs.state matches -134..134 run scoreboard players operation #side mobs.state = #dx mobs.state
execute unless score #facing mobs.state matches -134..134 run scoreboard players operation #side mobs.state *= #negative mobs.state
execute unless score #facing mobs.state matches -134..134 run scoreboard players operation #forward mobs.state = #dz mobs.state
execute if score #forward mobs.state matches ..-1 run scoreboard players operation #forward mobs.state *= #negative mobs.state
execute if score #side mobs.state matches 5.. if score #side mobs.state >= #forward mobs.state run tag @s add mob.crawl_left
execute if score #side mobs.state matches ..-5 run scoreboard players operation #side mobs.state *= #negative mobs.state
execute unless entity @s[tag=mob.crawl_left] if score #side mobs.state matches 5.. if score #side mobs.state >= #forward mobs.state run tag @s add mob.crawl_right
