# Keep the information recovery needs outside the controller.
data modify storage elytra:runtime entry set value {}
data modify storage elytra:runtime entry.id set from entity @s data.id
data modify storage elytra:runtime entry.kind set from entity @s data.kind
data modify storage elytra:runtime entry.fn set from entity @s data.cancel
data modify storage elytra:runtime entry.location set from entity @s data.location
data modify storage elytra:runtime live append from storage elytra:runtime entry
data remove storage elytra:runtime entry
