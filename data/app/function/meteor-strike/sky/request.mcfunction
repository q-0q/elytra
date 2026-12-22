# Request the cosmetic carrier above the same X/Z that the descent will use.
$execute if score @s meteorite.phase matches 3 align xz positioned ~0.5 $(approach_y) ~0.5 run function app:mobs/request/start {type:"meteorite_sky_carrier",level:1}
