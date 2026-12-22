tellraw @a[distance=..64] {text:"Meteor Strike cancelled. Check the site and mob bridge.",color:"red"}
function app:meteor-strike/cleanup with entity @s data
scoreboard players set @s meteorite.phase 6
return 0
