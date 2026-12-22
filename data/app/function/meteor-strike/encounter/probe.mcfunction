$execute positioned 0.0 ~ 0.0 positioned ~$(x) ~ ~$(z) if entity @s[distance=..$(limit)] run scoreboard players set #overlap meteorite.state 1
kill @s
