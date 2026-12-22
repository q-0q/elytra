$execute if score #sky_rendering meteorite.state matches 0 positioned ~8 $(start_y) ~ if loaded ~ ~ ~ run function app:meteor-strike/landing/model/small
playsound minecraft:entity.firework_rocket.launch master @a[distance=..64] ~ ~ ~ 1.5 0.7 0
