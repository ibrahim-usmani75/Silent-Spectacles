extends CanvasLayer

@onready var panel: PanelContainer = $Panel
@onready var list: RichTextLabel = $Panel/List


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	panel.hide()


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("journal"):
		return
	if panel.visible:
		_close()
		get_viewport().set_input_as_handled()
	elif not get_tree().paused:
		_open()
		get_viewport().set_input_as_handled()


func _open() -> void:
	var text := "[b]JOURNAL[/b]  (J to close)\n\n"
	if GameState.journal.is_empty():
		text += "Nothing recorded yet."
	for entry in GameState.journal:
		text += "[b]%s[/b]\n%s\n\n" % [entry["title"], entry["text"]]
	list.text = text
	panel.show()
	get_tree().paused = true


func _close() -> void:
	panel.hide()
	get_tree().paused = false
