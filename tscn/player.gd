extends CharacterBody2D

@export var player_walkspeedvroomm: int = 300

func _physics_process(delta: float) -> void:
	var dir: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = dir * player_walkspeedvroomm
	move_and_slide()
