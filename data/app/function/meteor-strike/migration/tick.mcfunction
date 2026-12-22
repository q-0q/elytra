# Migrate IDs before recovery, encounter cleanup, or mob ownership checks.
execute if score #migrate_hub meteorite.state matches 1 run function app:meteor-strike/migration/hub
execute in minecraft:overworld as @e[tag=mob.owned] unless score @s elytra.id matches 1.. run function app:meteor-strike/migration/owner
execute in minecraft:overworld as @e[type=minecraft:block_display,tag=meteorite.flight] unless score @s elytra.id matches 1.. run function app:meteor-strike/migration/owner
