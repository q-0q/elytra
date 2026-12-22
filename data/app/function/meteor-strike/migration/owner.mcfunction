# Old defenders and displays can load long after the upgrade.
execute if score @s em.id matches 1.. run scoreboard players operation @s elytra.id = @s em.id
