class_name Interactable
extends Area2D

signal interacted

@export var prompt_text: String = "Examine"
@export_multiline var message: String = ""

@onready var prompt: Label = $Prompt

var player_inside: bool = false



func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	prompt.hide()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_inside = true
		prompt.text = "[E] " + prompt_text
		prompt.show()


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_inside = false
		prompt.hide()


func _unhandled_input(event: InputEvent) -> void:
	if player_inside and event.is_action_pressed("interact"):
		interacted.emit()
		if message != "":
			Dialogue.show_lines(message.split("\n"))
