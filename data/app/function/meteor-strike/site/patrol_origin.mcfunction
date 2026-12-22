# Resolve the guardian by persistent site ID, not by the current landing lease.
scoreboard players operation #patrol_owner meteorite.state = @s elytra.id
$execute positioned 0.5 -1 0.5 positioned ~$(x) ~$(y) ~$(z) if loaded ~ ~ ~ run function app:meteor-strike/site/patrol with entity @s data.meteorite
