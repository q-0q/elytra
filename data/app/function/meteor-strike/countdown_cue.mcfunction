scoreboard players operation #seconds_left meteorite.state = @s duration
scoreboard players operation #seconds_left meteorite.state /= #second meteorite.state
title @a[distance=..64] actionbar {text:"Meteor impact in ",color:"gold",extra:[{score:{name:"#seconds_left",objective:"meteorite.state"}},{text:"s"}]}
playsound minecraft:block.note_block.hat master @a[distance=..30] ~ ~ ~ 1 1
