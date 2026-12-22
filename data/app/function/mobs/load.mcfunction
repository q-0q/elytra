# State is separate from event gameplay. Preserve the bridge coordinates on reload.
# Shared mob ownership IDs retain their original objective names for saved sites.
scoreboard objectives add elytra.state dummy
scoreboard objectives add elytra.id dummy
scoreboard players add #round elytra.state 0
scoreboard objectives add mobs.state dummy
scoreboard objectives add mob.yaw dummy
scoreboard objectives add mob.turn dummy
scoreboard objectives add mob.prev_x dummy
scoreboard objectives add mob.prev_z dummy
scoreboard players add #pending mobs.state 0
# A reload cancels an outstanding request rather than replaying it.
execute if score #pending mobs.state matches 1.. run scoreboard players set #pending mobs.state 2
