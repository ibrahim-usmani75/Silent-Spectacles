extends Interactable

@export var note_title: String = "Note"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	interacted.connect(_on_read)

func _on_read() -> void:
	GameState.add_entry(note_title, message.replace("\n", " "))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
