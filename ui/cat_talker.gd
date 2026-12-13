class_name CatTalker extends CenterContainer

@export var rich_text_label: RichTextLabel
@export var animation_player: AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.cat_talked.connect(_on_cat_talked)
	SignalBus.pawgliacci_talked.connect(_on_pawgliacci_talked)

func _on_cat_talked(phrase: String):
	rich_text_label.text = phrase
	animation_player.play(&"talk")
	await animation_player.animation_finished
	animation_player.play(&"RESET")

func _on_pawgliacci_talked() -> void:
	rich_text_label.text = "Hello. I'm Pawgliacci. You've been looking for me?"
	animation_player.play(&"talk")
	await animation_player.animation_finished
	rich_text_label.text = "Yes. I see. I hereby declare your problems solved."
	animation_player.play(&"talk")
	await animation_player.animation_finished
	rich_text_label.text = "You're welcome."
	animation_player.play(&"talk")
	await animation_player.animation_finished
	SignalBus.game_over.emit()
