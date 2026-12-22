execute unless score #delta mobs.state matches ..-3 run tag @s remove mob.turn_left
execute unless score #delta mobs.state matches 3.. run tag @s remove mob.turn_right
execute if score #delta mobs.state matches 3.. run tag @s add mob.turn_right
execute if score #delta mobs.state matches ..-3 run tag @s add mob.turn_left
execute unless score #delta mobs.state matches -2..2 run scoreboard players set @s mob.turn 3
