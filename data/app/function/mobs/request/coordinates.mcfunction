# Temporary probe captures the actual position rather than controller Pos.
data modify storage mobs:runtime pending.x set from entity @s Pos[0]
data modify storage mobs:runtime pending.y set from entity @s Pos[1]
data modify storage mobs:runtime pending.z set from entity @s Pos[2]
kill @s
