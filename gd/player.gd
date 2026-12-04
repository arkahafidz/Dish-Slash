extends CharacterBody2D

@export var hp: int = 50

@export var player_walkspeedvroomm: int = 400
@onready var orbit_loc: Node2D = $center
@onready var health_label: Label = $"../CanvasLayer/HealthLabel"

func _ready() -> void:
	health_ui()

func _physics_process(delta: float) -> void:
	var dir: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = dir * player_walkspeedvroomm
	move_and_slide()
	orbit_loc.rotation += 10 * delta
	
func take_dmg_plr(amount: int) -> void:
	hp -= amount
	health_ui()
	if hp <= 0:
		queue_free()

func health_ui() -> void:
	health_label.text = "Health: " + str(hp)
