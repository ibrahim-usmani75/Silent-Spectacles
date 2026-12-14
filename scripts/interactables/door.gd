extends Interactable

@export var locked_message: String = "Locked."

@onready var blocker_shape: CollisionShape2D = $Blocker/CollisionShape2D
@onready var sprite: Sprite2D = $Sprite2D

var is_open: bool = false


func _ready() -> void:
	super()
	interacted.connect(_on_interacted)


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


func _open() -> void:
	is_open = true
	player_inside = false
	blocker_shape.set_deferred("disabled", true)
	sprite.modulate.a = 0.3
	prompt.text = "Unlocked"
	prompt.show()
	await get_tree().create_timer(1.5).timeout
	prompt.hide()
