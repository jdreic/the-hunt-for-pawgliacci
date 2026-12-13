class_name Treat extends Resource

@export var name: String
@export var description: String
@export var texture: Texture2D

var preference: Preference

func _init() -> void:
	preference = Preference.new()
	preference.host = self
