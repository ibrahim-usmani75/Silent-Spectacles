extends Control

const TITLE := "res://scenes/ui/title_screen.tscn"

@onready var summary: Label = $Center/Summary
@onready var back_button: Button = $Center/BackButton

# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	get_tree().paused = false  #never arrive here frozen
	#"%d" is replaced by the number of journal entries collected
	summary.text = "Journal entries found: %d" % GameState.journal.size()
	#returns to the title
	back_button.pressed.connect(func(): get_tree().change_scene_to_file(TITLE))
	back_button.grab_focus()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
