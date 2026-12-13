class_name PreferenceDisplay extends PanelContainer

const cat_preference_display_scene: PackedScene = preload("res://preferences/cat_preference_display.tscn")

@export var title: String
@export var title_label: RichTextLabel
@export var preference: Preference
@export var container: VBoxContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.preferences_assigned.connect(construct_displays)
	if title:
		title_label.text = title
	if preference:
		set_preference(preference)

func set_title(_title: String) -> void:
	title = _title
	title_label.text = _title

func set_preference(_preference: Preference) -> void:
	if preference:
		preference.revealed_weight.disconnect(_on_preference_revealed_weight)
		construct_displays()
	preference = _preference
	preference.revealed_weight.connect(_on_preference_revealed_weight)

func _on_preference_revealed_weight() -> void:
	construct_displays()

func construct_displays() -> void:
	for i: int in range(preference.cats.size()):
		var cat: Cat = preference.cats[i]
		var weight: int = preference.weight_for_cat(cat)	
		var display: CatPreferenceDisplay = container.get_children()[9 - weight + 1]
		display.weight = weight
		if preference.is_cat_weight_known(cat):
			display.cat = cat
			if preference.is_king_opinion_known(cat):
				display.king_opinion = preference.king_opinion_for_cat(cat)
		display.redraw()
		display.show()
