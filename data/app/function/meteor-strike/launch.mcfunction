execute unless dimension minecraft:overworld run return run tellraw @s {text:"Meteor Strike requires the Overworld.",color:"red"}
execute unless loaded 0 0 0 run return run tellraw @s {text:"The Meteor Strike management chunk is still loading.",color:"red"}
execute if score #migrate_hub meteorite.state matches 1 run function app:meteor-strike/migration/hub
execute if data storage meteorite:runtime incoming run function app:meteor-strike/recover with storage meteorite:runtime incoming
execute if data storage meteorite:runtime incoming run return run tellraw @s {text:"A Meteor Strike is already incoming.",color:"yellow"}
$data modify storage meteorite:runtime launch set value {preset:"$(preset)",radius:$(radius),duration:$(duration),location:{dimension:"minecraft:overworld"}}
data modify storage meteorite:runtime launch.location.x set from entity @s Pos[0]
data modify storage meteorite:runtime launch.location.y set from entity @s Pos[1]
data modify storage meteorite:runtime launch.location.z set from entity @s Pos[2]
execute positioned 0.0 0.0 0.0 store result score #launched meteorite.state summon minecraft:marker run function app:meteor-strike/start/controller with storage meteorite:runtime launch
data remove storage meteorite:runtime launch
return run scoreboard players get #launched meteorite.state
