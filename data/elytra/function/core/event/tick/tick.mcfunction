function elytra:core/event/live/reconcile

# fetch all elytra event markers, and for each, call entity_tick
# with that event marker as the entity context
execute as @e[type=minecraft:marker,tag=elytraEvent] at @s run function elytra:core/event/tick/entity_tick


