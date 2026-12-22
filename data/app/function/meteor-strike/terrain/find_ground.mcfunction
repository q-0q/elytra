# Walk down through canopy and air without touching the site during preflight.
execute if block ~ ~-1 ~ #app:meteor-strike/excavatable run return 1
execute if score #impact_surface meteorite.state matches ..-40 run return 0
execute unless block ~ ~-1 ~ #app:meteor-strike/air unless block ~ ~-1 ~ #app:meteor-strike/impact_vegetation run return 0
scoreboard players remove #impact_surface meteorite.state 1
execute positioned ~ ~-1 ~ run return run function app:meteor-strike/terrain/find_ground
