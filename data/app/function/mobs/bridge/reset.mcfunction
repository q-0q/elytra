$execute in minecraft:overworld if loaded $(x) $(y) $(z) if block $(x) $(y) $(z) minecraft:command_block run data merge block $(x) $(y) $(z) {auto:0b,Command:"",TrackOutput:1b}
