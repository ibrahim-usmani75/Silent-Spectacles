extends Interactable

@export var figure : MemoryFigure #memory that must be watched first
@export var badge_title : String = "Meridian Institute badge"

var collected : bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	set_deferred("monitoring", false) #inactive until memory is watched
	if GameState.has_badge:
		collected = true
		return
		
	#only the first finished walk unlocks the cabinet
	figure.sequence_finished.connect(_on_memory_watched, CONNECT_ONE_SHOT)
	interacted.connect(_pick_up)
	
func _on_memory_watched() -> void:
	set_deferred("monitoring", true) #allowing ari to search
	
func _on_body_entered(body: Node2D) -> void:
	if collected:
		return #already searched, so display no prompt
	super(body)

func _pick_up() -> void:
	collected = true
	GameState.has_badge = true
	#dialogue box is opened by Interactable using message field , so only need to file the journal entry and hide the prompt
	GameState.add_entry(badge_title, message.replace("\n", " "))
	player_inside = false
	prompt.hide()
		
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
