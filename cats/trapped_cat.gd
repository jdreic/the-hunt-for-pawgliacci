@tool class_name TrappedCat extends Control

@export var name_label: RichTextLabel
@export var cat: Cat
@export var texture_rect: TextureRect
@export var animation_player: AnimationPlayer
@export var pet_button: Button

signal cat_petted(cat: Cat)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if cat:
		set_cat(cat)
	SignalBus.pawgliacci_talked.connect(_on_pawgliacci_talked)

func set_cat(_cat: Cat) -> void:
	cat = _cat
	texture_rect.texture = cat.texture
	name_label.text = cat.name
	pet_button.show()

func hide_pet_button() -> void:
	pet_button.hide()

func remove_cat() -> void:
	animation_player.play(&"pet")
	await animation_player.animation_finished
	cat = null
	texture_rect.texture = null
	hide()

func _on_pet_button_pressed() -> void:
	cat_petted.emit(cat)

func _on_pawgliacci_talked() -> void:
	animation_player.play(&"pet_pawgliacci")
