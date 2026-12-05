extends CharacterBody2D

@onready var orbit_loc: Node2D = $center
@onready var health_label: Label = $"../StatusUI/HealthLabel"

func _ready() -> void:
	health_ui()

func _physics_process(delta: float) -> void:
	var dir: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = dir * Events.player_walkspeed
	move_and_slide()
	orbit_loc.rotation += 10 * delta
	
func take_dmg_plr(amount: int) -> void:
	Events.player_hp -= amount
	health_ui()
	if Events.player_hp <= 0:
		queue_free()

func health_ui() -> void:
	health_label.text = "Health: " + str(Events.player_hp)
