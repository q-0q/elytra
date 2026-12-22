# The crater clears the placement volume. The saved floor still needs support.
$execute positioned ~ $(impact_y) ~ positioned ~ ~$(floor) ~ unless function app:meteor-strike/terrain/generated/$(preset)/check_floor run return run function app:meteor-strike/terrain/reject_site {reason:"The planned crater floor has lost its support."}
return 1
