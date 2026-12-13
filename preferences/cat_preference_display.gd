@tool class_name CatPreferenceDisplay extends HBoxContainer

@export var cat: Cat
@export var weight: int
@export var king_opinion: int

@export var name_label: RichTextLabel
@export var descriptor: RichTextLabel
@export var king_says: RichTextLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	redraw()

func redraw() -> void:
	if weight:
		name_label.text = "%s. " % [11 - weight]# WEIGHT_DESCRIPTORS[weight]if cat:
	if cat:
		name_label.text += cat.name
	if weight:
		descriptor.text = "%s/10" % [weight]
	if king_opinion != 0:
		if king_opinion == Preference.MORE:
			king_says.text = "^"
		else:
			king_says.text = "v"
	else:
		king_says.text = ""
