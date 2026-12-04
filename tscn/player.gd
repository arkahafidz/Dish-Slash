extends CharacterBody2D

@export var player_walkspeedvroomm: int = 400
@onready var orbit_loc: Node2D = $center

func _physics_process(delta: float) -> void:
	var dir: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = dir * player_walkspeedvroomm
	move_and_slide()
	orbit_loc.rotation += 10 * delta


func _on_knive_area_entered(area: Area2D) -> void:
	pass # Replace with function body.
