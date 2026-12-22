# Called on stop or recovery with the exact owner ID, even without a controller.
$function app:meteor-strike/landing/cleanup {id:$(id)}
$function app:mobs/cleanup_owner {id:$(id)}
