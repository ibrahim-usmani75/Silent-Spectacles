extends Interactable 

@export_file("*.tscn") var ending_scene: String = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	interacted.connect(_on_used)
	
	

func _on_used() -> void:
	#not ready yet: nudge the player back toward the puzzle
	if not GameState.has_badge:
		Dialogue.show_lines(PackedStringArray([
			"The projector is dead. Something in this room must explain why."
		]))
		return
	#badge found so load the ending
	get_tree().change_scene_to_file.call_deferred(ending_scene)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
