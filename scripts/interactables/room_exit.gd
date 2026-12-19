extends Interactable

# the room to load
@export_file("*.tscn") var target_scene: String = ""


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	interacted.connect(_go)

func _go() -> void:
	if target_scene == "":
		push_warning("RoomExit has no Target Scene set")
		return
	
	get_tree().change_scene_to_file.call_deferred(target_scene)
	#call deferred safely waits until current input is finished

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
