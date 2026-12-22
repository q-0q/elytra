# Copy ownership before releasing the landing lease. meteorite.current is synchronous.
execute store result score #handoff_ok meteorite.state in minecraft:overworld positioned 0.0 0.0 0.0 summon minecraft:marker run function app:meteor-strike/encounter/create
execute unless score #handoff_ok meteorite.state matches 1 run return run function app:meteor-strike/cancel
tellraw @a {text:"The meteor has landed. Break the diamond ore core.",color:"light_purple"}
scoreboard players set @s meteorite.phase 6
# Bypass cancellation cleanup: the encounter now owns the defender.
return 1
