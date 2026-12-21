# Expiry is a successful exit, independent of cancellation.
execute if data entity @s data.id run function elytra:core/event/live/release with entity @s data
function elytra:core/event/end/end
kill @s
