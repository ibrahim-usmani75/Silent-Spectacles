extends Interactable

@export var locked_message: String = "Locked."
@export var door_id: String = "projection_door"  # Unique name per door

@onready var blocker_shape: CollisionShape2D = $Blocker/CollisionShape2D
@onready var sprite: Sprite2D = $Sprite2D

var is_open: bool = false


func _ready() -> void:
	super()
	interacted.connect(_on_interacted)
	# Coming back into this room: restore the open door silently
	if door_id in GameState.opened_doors:
		_apply_open()


func _on_body_entered(body: Node2D) -> void:
	if is_open:
		return
	super(body)


func _on_interacted() -> void:
	if is_open:
		return
	if GameState.has_key:
		_open()
	else:
		prompt.text = locked_message
		await get_tree().create_timer(1.5).timeout
		if player_inside and not is_open:
			prompt.text = "[E] " + prompt_text


func _apply_open() -> void:
	# The physical change only (no message), reused when the room reloads
	is_open = true
	blocker_shape.set_deferred("disabled", true)
	sprite.modulate.a = 0.3


func _open() -> void:
	_apply_open()
	GameState.opened_doors.append(door_id)  # Remember it across rooms
	player_inside = false
	prompt.text = "Unlocked"
	prompt.show()
	await get_tree().create_timer(1.5).timeout
	prompt.hide()
