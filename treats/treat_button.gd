@tool class_name TreatButton extends TextureButton

@export var treat: Treat

signal activated(treat: Treat)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if treat:
		texture_normal = treat.texture
	if !Engine.is_editor_hint():
		pressed.connect(_on_pressed)
		SignalBus.treat_used.connect(_on_treat_used)
		SignalBus.treat_freed.connect(_on_treat_freed)

func _on_pressed() -> void:
	activated.emit(treat)

func _on_treat_used(_treat: Treat) -> void:
	if _treat == treat:
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		modulate = Color(1, 1, 1, 0.5)

func _on_treat_freed(_treat: Treat) -> void:
	if treat == _treat:
		mouse_filter = Control.MOUSE_FILTER_STOP
		modulate = Color.WHITE
