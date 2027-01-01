extends Control

#when the game starts
const FIRST_ROOM := "res://scenes/rooms/Room01.tscn"

@onready var play_button: Button = $Menu/PlayButton
@onready var quit_button: Button = $Menu/QuitButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play_button.pressed.connect(_on_play)
	quit_button.pressed.connect(get_tree().quit)
	play_button.grab_focus() #allows Enter/Space press Play without the mouse

func _on_play() -> void:
	GameState.reset()  # Start with a clean slate
	get_tree().change_scene_to_file(FIRST_ROOM)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
