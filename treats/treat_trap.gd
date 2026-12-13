class_name TreatTrap extends Control

@export var texture_rect: TextureRect
@export var button: Button

var current_treat: Treat

signal trap_set

func is_active() -> bool:
	return (current_treat != null)

func prime_trap(treat: Treat) -> void:
	show()
	button.show()
	_set_current_treat(treat)

func unprime_trap() -> void:
	hide()
	button.hide()
	_set_current_treat(null)

func set_trap() -> void:
	button.hide()
	trap_set.emit()
	SignalBus.treat_used.emit(current_treat)

func unset_trap() -> void:
	hide()
	SignalBus.treat_freed.emit(current_treat)
	_set_current_treat(null)

func _set_current_treat(treat: Treat) -> void:
	if treat:
		current_treat = treat
		texture_rect.texture = current_treat.texture
	else:
		current_treat = null
		texture_rect.texture = null
