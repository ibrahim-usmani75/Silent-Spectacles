extends CharacterBody2D

@export var speed: float = 250.0
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
# Tracks where the player is facing even when standing still
var facing_direction: String = "front"

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * speed
	move_and_slide()
	
	update_animation(direction)

func update_animation(dir: Vector2) -> void:
	if dir != Vector2.ZERO:
		# Update facing direction based on dominant axis
		if abs(dir.x) > abs(dir.y):
			facing_direction = "right" if dir.x > 0 else "left"
		else:
			facing_direction = "front" if dir.y > 0 else "back"
			
		# no run art yet
		# Change back to "run_" + facing_direction later
		anim.play("idle_" + facing_direction)
	else:
		# Play the matching idle animation when stopped
		anim.play("idle_" + facing_direction)
