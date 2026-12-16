class_name MemorySet
extends Node2D

@export var owner_name: String = "Elias"
@export var memory_color: Color = Color(0.88, 0.63, 0.25)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate = Color(memory_color, 0.75)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
