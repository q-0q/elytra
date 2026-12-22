function app:meteor-strike/update_players
# Elytra calls tick before decrementing duration. Exact second boundaries are multiples of 20.
scoreboard players operation #cue_tick meteorite.state = @s duration
scoreboard players operation #cue_tick meteorite.state %= #second meteorite.state
execute if score #cue_tick meteorite.state matches 0 run function app:meteor-strike/countdown_cue
scoreboard players operation #cue_tick meteorite.state %= #outline_interval meteorite.state
execute if score #cue_tick meteorite.state matches 0 run function app:meteor-strike/render_hotzone
