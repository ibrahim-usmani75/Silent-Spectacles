extends Interactable

@export var figure: MemoryFigure

var collected: bool = false
#dmdd
func _ready() -> void:
	super()
	if GameState.has_key:
		collected = true  # Already taken in an earlier visit, so stay inactive
		return
	set_deferred("monitoring", false)
	figure.sequence_finished.connect(_on_memory_watched, CONNECT_ONE_SHOT)
	interacted.connect(_pick_up)


func _on_memory_watched() -> void:
	set_deferred("monitoring", true)


func _on_body_entered(body: Node2D) -> void:
	if collected:
		return
	super(body)


func _pick_up() -> void:
	collected = true
	GameState.has_key = true
	GameState.add_entry("Brass key", "Hidden where the memory figure stopped. It should open the locked door.")
	player_inside = false
	prompt.text = "Found: brass key"
	prompt.show()
	await get_tree().create_timer(2.0).timeout
	prompt.hide()
