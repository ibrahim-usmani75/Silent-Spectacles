extends Node2D

@export var tint: ColorRect


func _ready() -> void:
	_set_active(false)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_visibility"):
		_set_active(not visible)
		

func _set_active(active: bool) -> void:
	visible = active
	if tint:
		tint.visible = active
