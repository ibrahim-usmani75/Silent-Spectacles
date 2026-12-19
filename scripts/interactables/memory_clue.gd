extends Interactable

@export var clue_title: String = "Memory clue"
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	super()
	interacted.connect(_on_found)
	# Re-check whenever this node is shown or hidden by the spectacles
	visibility_changed.connect(_refresh)
	_refresh

func _refresh() -> void:
	# is_visible_in_tree() is false if any parent (like SeraMemory) is hidden
	var active := is_visible_in_tree()
	set_deferred("monitoring", active) # if clue is hidden then no detection
	if not active:
		player_inside = false
		prompt.hide()

func _on_found() -> void:
	GameState.add_entry(clue_title, message.replace("\n", " "))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
