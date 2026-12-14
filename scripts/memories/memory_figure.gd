class_name MemoryFigure
extends Node2D

signal sequence_finished

## Offsets from the starting position, visited in order.
@export var path_points: Array[Vector2] = []
@export var move_speed: float = 80.0
@export var loop_pause: float = 1.5

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var start_position: Vector2
var last_facing: String = "front"
var tween: Tween

func _ready() -> void:
	start_position = position
	visibility_changed.connect(_on_visibility_changed)
	_idle()


func _on_visibility_changed() -> void:
	if is_visible_in_tree():
		_play_sequence()
	elif tween:
		tween.kill()


func _play_sequence() -> void:
	if tween:
		tween.kill()
	position = start_position
	if path_points.is_empty():
		return

	tween = create_tween()
	var current := start_position
	for offset in path_points:
		var target := start_position + offset
		var duration := current.distance_to(target) / move_speed
		tween.tween_callback(_face.bind(current, target))
		tween.tween_property(self, "position", target, duration)
		current = target
		
	tween.tween_callback(sequence_finished.emit)
	tween.tween_callback(_idle)
	tween.tween_interval(loop_pause)
	tween.finished.connect(_play_sequence)


func _face(from: Vector2, to: Vector2) -> void:
	var dir := to - from
	if abs(dir.x) > abs(dir.y):
		last_facing = "right" if dir.x > 0 else "left"
	else:
		last_facing = "front" if dir.y > 0 else "back"
	anim.play("run_" + last_facing)


func _idle() -> void:
	anim.play("idle_" + last_facing)
