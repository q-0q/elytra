# The cut replaces obstructions at floor level and clears the volume above it.
# Keep the layer underneath intact and require natural support there.
execute if block ~ ~-1 ~ #app:meteor-strike/floor_support run return 1
return 0
