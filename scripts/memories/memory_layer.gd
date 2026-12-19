extends Node2D

@export var tint: ColorRect

var sets: Array[MemorySet] = []
var current: int = -1


func _ready() -> void:
	for child in get_children():
		if child is MemorySet:
			sets.append(child)
	_show_set(-1)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_visibility"):
		var next := current + 1
		if next >= sets.size():
			next = -1
		_show_set(next)
		
	#hdffffdddd
	
func _show_set(index: int) -> void:
	current = index
	for i in sets.size():
		sets[i].visible = (i == current)
	if tint:
		tint.visible = current >= 0
		if current >= 0:
			tint.color = Color(sets[current].memory_color, 0.2)
