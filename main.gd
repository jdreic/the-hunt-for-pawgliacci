class_name Main extends Control

@export var active_location: Location
@export var active_index: int = 0
@export var cat_talker: CatTalker
@export var animation_player: AnimationPlayer
@export var story_display: PanelContainer

@export var show_story: bool = true
@export var location_selector_anchor: Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for location: Location in _get_locations():
		location.cat_petted.connect(_on_cat_petted)
		location.go_left.connect(_on_go_left)
		location.go_right.connect(_on_go_right)
	for location_selector: LocationSelector in _get_location_selectors():
		location_selector.location_selected.connect(_on_location_selected)
	_assign_preferences()
	SignalBus.preferences_assigned.emit()
	_show_active_location()
	SignalBus.game_over.connect(_win_game)
	if show_story:
		animation_player.play(&"story")
		location_selector_anchor.hide()
		active_location.location_prefs_display.hide()
		active_location.treat_selector.hide()

func _assign_preference(prefs: Array[Preference]):
	var cats: Array[Cat] = Resources.CATS.duplicate()
	cats.shuffle()
	prefs.shuffle()
	var start_positions: Array = range(10)
	start_positions.shuffle()
	for i in range(10):
		var start_position: int = start_positions.pop_front()
		for pref: Preference in prefs:
			var offset: int = prefs.find(pref)
			pref.cats[i] = cats[(start_position + offset) % 10]

func _assign_preferences() -> void:
	var locations: Array[Location] = _get_locations()
	var location_prefs: Array[Preference]
	location_prefs.assign(locations.map(func(l: Location): return l.preference))
	var treat_prefs: Array[Preference]
	treat_prefs.assign(Resources.TREATS.map(func(t: Treat): return t.preference))
	_assign_preference(location_prefs)
	_assign_preference(treat_prefs)

func _show_active_location() -> void:
	cat_talker.hide()
	for location: Location in _get_locations():
		if location == active_location:
			location.activate()
		else:
			location.deactivate()

func _get_locations() -> Array[Location]:
	var locs: Array[Location]
	locs.assign(get_tree().get_nodes_in_group(&"Locations"))
	return locs

func _on_go_right() -> void:
	var locations: Array[Location] = _get_locations()
	active_index += 1
	active_location = locations[active_index % 10]
	_show_active_location()

func _on_go_left() -> void:
	var locations: Array[Location] = _get_locations()
	active_index -= 1
	active_location = locations[active_index % 10]
	_show_active_location()

func _on_location_selected(location: Location) -> void:
	var locations: Array[Location] = _get_locations()
	active_index = locations.find(location)
	active_location = location
	_show_active_location()

func _get_location_selectors() -> Array[LocationSelector]:
	var loc_sels: Array[LocationSelector]
	loc_sels.assign(get_tree().get_nodes_in_group(&"Location Selectors"))
	return loc_sels

func _on_cat_petted(cat: Cat, treat: Treat, location: Location) -> void:
	if cat.is_king:
		SignalBus.pawgliacci_talked.emit()
		return
	var treat_pref: Preference = treat.preference
	var loc_pref: Preference = location.preference
	if treat_pref.is_cat_weight_known(cat) and loc_pref.is_cat_weight_known(cat):
		if treat_pref.is_king_opinion_known(cat) and loc_pref.is_king_opinion_known(cat):
			pass
		elif treat_pref.is_king_opinion_known(cat):
			loc_pref.reveal_king_opinion(cat)
		elif loc_pref.is_king_opinion_known(cat):
			treat_pref.reveal_king_opinion(cat)
		else:
			if treat_pref.king_opinion_for_cat(cat) == Preference.MORE:
				treat_pref.reveal_king_opinion(cat)
			elif loc_pref.king_opinion_for_cat(cat) == Preference.MORE:
				loc_pref.reveal_king_opinion(cat)
			else:
				[loc_pref, treat_pref].pick_random().reveal_king_opinion(cat)
	elif loc_pref.is_cat_weight_known(cat):
		treat_pref.reveal_weight(cat)
	elif treat_pref.is_cat_weight_known(cat):
		loc_pref.reveal_weight(cat)
	else:
		if loc_pref.weight_for_cat(cat) > treat_pref.weight_for_cat(cat):
			loc_pref.reveal_weight(cat)
		else:
			treat_pref.reveal_weight(cat)

func _win_game() -> void:
	get_tree().change_scene_to_file("res://ui/win_screen.tscn")


func _on_start_button_pressed() -> void:
	story_display.hide()
	location_selector_anchor.show()
	active_location.location_prefs_display.show()
	active_location.treat_selector.show()
