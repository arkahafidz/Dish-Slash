extends Area2D

var powerup_list: Array[String] = [
	"Speedup +15 for 10s",
	"Attack +10 for 10s",
	"Heal +10"
]

var selected_powerup: String = ""

@onready var sprite2d: Sprite2D = $Sprite2D

func _ready() -> void:
	randomize_powerup()
	apply_powerup()

func randomize_powerup() -> void:
	selected_powerup = powerup_list.pick_random()
	
func apply_powerup() -> void:
	if selected_powerup == "Speedup +15 for 10s":
		sprite2d.modulate = Color.SKY_BLUE
		
	elif selected_powerup == "Attack +10 for 10s":
		sprite2d.modulate = Color.DARK_RED
	
	elif selected_powerup == "Heal +10":
		sprite2d.modulate = Color.SEA_GREEN


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		Events.sound_triggered.emit()
		apply_buff()
		queue_free()

func apply_buff() -> void:
	if selected_powerup == "Speedup +15 for 10s":
		Events.speed_buff()
	elif selected_powerup == "Attack +10 for 10s":
		Events.damage_buff()
	elif selected_powerup == "Heal +10":
		Events.heal_buff()
		Events.health_label_triggered.emit()
		
