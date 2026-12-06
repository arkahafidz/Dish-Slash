extends Area2D

var powerup_list: Array[String] = [
	"Speedup +15 for 10s",
	"Attack +10 for 10s"
]

var selected_powerup: String = ""

@onready var sprite2d: Sprite2D = $Sprite2D

func _ready() -> void:
	randomize_powerup()
	apply_powerup()
	body_entered.connect(_on_body_entered)

func randomize_powerup() -> void:
	selected_powerup = powerup_list.pick_random()
	
func apply_powerup() -> void:
	if selected_powerup == "Speedup +15 for 10s":
		print("a")
		sprite2d.modulate = Color.BLUE
		
	elif selected_powerup == "Attack +10 for 10s":
		print("b")
		sprite2d.modulate = Color.RED


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		apply_buff()
		queue_free()

func apply_buff() -> void:
	if selected_powerup == "Speedup +15 for 10s":
		print("vroom vroom")
		Events.speed_buff()
	elif selected_powerup == "Attack +10 for 10s":
		Events.damage_buff()
		print("bang bang")
