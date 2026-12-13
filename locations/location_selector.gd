@tool class_name LocationSelector extends PanelContainer

@export var location: Location
@export var texture_rect: TextureButton
@export var animation_player: AnimationPlayer

signal location_selected(location: Location)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if location and texture_rect:
		texture_rect.texture_normal = location.background_texture
	if Engine.is_editor_hint():
		return
	SignalBus.location_baited.connect(_on_location_baited)
	SignalBus.location_occupied.connect(_on_location_occupied)
	SignalBus.location_freed.connect(_on_location_freed)


func _on_texture_button_pressed() -> void:
	location_selected.emit(location)
	
func _on_location_baited(_location: Location) -> void:
	if _location == location:
		animation_player.play(&"wait")

func _on_location_occupied(_location: Location) -> void:
	if _location == location:
		animation_player.play(&"flash")

func _on_location_freed(_location: Location) -> void:
	if _location == location:
		animation_player.play(&"RESET")
