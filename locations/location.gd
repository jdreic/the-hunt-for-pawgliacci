@tool class_name Location extends Control

const CAT_FIND_COEFFICIENT := 30
const AFFINITY_COEFFICIENT := 3

@export var location_name: String
@export var background_texture: Texture
@export var background: TextureRect
@export var trapped_cat: TrappedCat
@export var treat_trap: TreatTrap
@export var cat_approach_timer: Timer
@export var location_prefs_display: PreferenceDisplay
@export var treat_prefs_display: PreferenceDisplay
@export var treat_pref_displays: Array[PreferenceDisplay]
@export var treat_buttons: Array[TreatButton]
@export var treat_selector: HBoxContainer

var is_active: bool = false
var is_trap_set: bool = false
var preference: Preference
@onready var _rng: RandomNumberGenerator = RandomNumberGenerator.new()

signal cat_petted(cat: Cat, treat: Treat, location: Location)
signal go_right
signal go_left

func activate() -> void:
	is_active = true
	show()

func deactivate() -> void:
	is_active = false
	hide()
	if !is_trap_set:
		for display: PreferenceDisplay in treat_pref_displays:
			display.hide()
		treat_trap.unprime_trap()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if background_texture:
		background.texture = background_texture
	if Engine.is_editor_hint():
		return
	if location_name:
		location_prefs_display.set_title(location_name)
	preference = Preference.new()
	preference.host = self
	location_prefs_display.set_preference(preference)
	for i in range(10):
		var treat_button: TreatButton = treat_buttons[i] as TreatButton
		var display: PreferenceDisplay = treat_pref_displays[i] as PreferenceDisplay
		treat_button.activated.connect(_on_treat_button_pressed)
		display.set_preference(treat_button.treat.preference)
		display.set_title(treat_button.treat.name)

func _on_treat_button_pressed(treat: Treat) -> void:
	if is_active and !is_trap_set:
		treat_trap.prime_trap(treat)
		for display: PreferenceDisplay in treat_pref_displays:
			if display.preference == treat.preference:
				display.show()
			else:
				display.hide()

func _on_treat_trap_set() -> void:
	cat_approach_timer.start()
	is_trap_set = true
	SignalBus.location_baited.emit(self)

func _on_cat_approach_timer_timeout() -> void:
	if _check_for_cat():
		cat_approach_timer.stop()
		SignalBus.location_occupied.emit(self)

func _check_for_king() -> bool:
	var king: Cat = Resources.get_king()
	var loc_weight = preference.weight_for_cat(king)
	var treat_weight = treat_trap.current_treat.preference.weight_for_cat(king)
	if loc_weight + treat_weight == 20:
		return true
	return false

func _check_for_cat() -> bool:
	var king: Cat = Resources.get_king()
	var is_king_satisfied: bool = _check_for_king()
	if is_king_satisfied:
		trapped_cat.set_cat(Resources.get_king())
		trapped_cat.show()
		return true
	if _rng.randf_range(0, CAT_FIND_COEFFICIENT) > 1:
		return false
	var weights: Array = []
	weights.resize(10)
	weights.fill(0)
	for cat: Cat in Resources.CATS.filter(func(c: Cat): return !c.is_trapped):
		var loc_weight: float = preference.weight_for_cat(cat)
		var treat_weight: float = treat_trap.current_treat.preference.weight_for_cat(cat)
		weights[Resources.CATS.find(cat)] = (loc_weight + treat_weight)**AFFINITY_COEFFICIENT
	var selected_cat = Resources.CATS[_rng.rand_weighted(weights)]
	if selected_cat == king or selected_cat.is_trapped:
		return false
	trapped_cat.set_cat(selected_cat)
	selected_cat.is_trapped = true
	trapped_cat.show()
	return true

func _on_trapped_cat_cat_petted(cat: Cat) -> void:
	cat_petted.emit(cat, treat_trap.current_treat, self)
	if cat.is_king:
		return
	cat.is_trapped = false
	trapped_cat.hide_pet_button()
	trapped_cat.remove_cat()
	treat_trap.unset_trap()
	is_trap_set = false
	SignalBus.location_freed.emit(self)

func _on_go_left_button_pressed() -> void:
	go_left.emit()

func _on_go_right_button_pressed() -> void:
	go_right.emit()
