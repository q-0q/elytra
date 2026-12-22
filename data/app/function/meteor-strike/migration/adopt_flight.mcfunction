# Pre-registry builds kept one incoming Small ID in this score.
execute store result storage meteorite:runtime legacy.id int 1 run scoreboard players get #live.4 em.state
execute store result score #legacy_adopted meteorite.state run function app:meteor-strike/migration/adopt_controller with storage meteorite:runtime legacy
execute unless score #legacy_adopted meteorite.state matches 1 run function app:meteor-strike/cleanup with storage meteorite:runtime legacy
data remove storage meteorite:runtime legacy
scoreboard players reset #live.4 em.state
