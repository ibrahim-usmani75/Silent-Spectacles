extends CanvasLayer

#initialisation of variables

@onready var panel: PanelContainer = $Panel
@onready var label: Label = $Panel/Label

var lines: PackedStringArray = []
var index: int = 0
var can_advance: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	panel.hide()

func show_lines(new_lines: PackedStringArray) -> void:
	if new_lines.is_empty():
		return
	lines = new_lines
	index = 0
	label.text = lines[0]
	panel.show()
	get_tree().paused = true
	can_advance = false
	await get_tree().process_frame
	can_advance = true

func _unhandled_input(event: InputEvent) -> void:
	if not panel.visible or not can_advance:
		return
	if event.is_action_pressed("interact"):
		get_viewport().set_input_as_handled()
		index += 1
		if index >= lines.size():
			panel.hide()
			get_tree().paused = false
		else:
			label.text = lines[index]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
