# fetch all elytra event markers, and for each, call entity_tick
# with that event marker as the entity context
execute as @e[tag=elytraEvent] at @s run function elytra:core/event/tick/entity_tick


