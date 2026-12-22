# forceload 0 0 as this chunk is where elytra event
# markers are summoned
forceload add 0 0

# configure scoreboard variables
scoreboard objectives add duration dummy

tellraw @a {text: "elytra loaded.", color: "green"}