extends Node

@warning_ignore("unused_signal")
signal preferences_assigned

@warning_ignore("unused_signal")
signal treat_used(treat: Treat)
@warning_ignore("unused_signal")
signal treat_freed(treat: Treat)

@warning_ignore("unused_signal")
signal location_baited(location: Location)
@warning_ignore("unused_signal")
signal location_occupied(location: Location)
@warning_ignore("unused_signal")
signal location_freed(location: Location)

@warning_ignore("unused_signal")
signal cat_talked(phrase: String)

@warning_ignore("unused_signal")
signal pawgliacci_talked
@warning_ignore("unused_signal")
signal game_over
