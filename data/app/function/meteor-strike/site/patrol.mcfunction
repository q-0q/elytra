# Request a walk back outside the patrol volume. Clear the request near the spawn post.
$execute positioned ~-$(edge) ~-4 ~-$(edge) as @e[tag=mob.owned,tag=mob.type.meteor_guardian] if score @s elytra.id = #patrol_owner meteorite.state unless entity @s[dx=$(span),dy=6,dz=$(span)] run tag @s add mob.return_to_post
$execute positioned ~$(post) ~ ~ as @e[tag=mob.owned,tag=mob.type.meteor_guardian,tag=mob.return_to_post,distance=..2.5] if score @s elytra.id = #patrol_owner meteorite.state run tag @s remove mob.return_to_post
