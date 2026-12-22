$data modify storage meteorite:runtime rejection set value "$(reason)"
$tellraw @a[distance=..64] {text:"Meteorite site rejected. $(reason)",color:"red"}
return 0
