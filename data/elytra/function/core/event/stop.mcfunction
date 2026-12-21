execute if data entity @s data.id run function elytra:core/event/live/release with entity @s data
execute if data entity @s data.id if data entity @s data.cancel run function elytra:core/event/run {action:"cancel"}
kill @s
return 0
