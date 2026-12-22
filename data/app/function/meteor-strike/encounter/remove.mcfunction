# Preserve terrain. Unloaded owned mobs are removed by maintenance on load.
function app:mobs/cleanup_owner with entity @s data
kill @s
