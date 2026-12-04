extends CharacterBody2D

var hp: int = 10
var spd: int = 200
var dmg: int = 10
var kills: int = 0

var player: Node2D

@onready var KillsLabel: Label = $"../CanvasLayer/KillsLabel"

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")
	update_kills_label()

func _physics_process(delta: float) -> void:
	var dir: Vector2 = global_position.direction_to(player.global_position)
	velocity = dir * spd
	move_and_slide()

func take_dmg(amount: int) -> void:
	hp -= amount
	if hp <= 0: 
		queue_free()
		kills += 1
		update_kills_label()
		
func update_kills_label() -> void:
	KillsLabel.text = "Kills: " + str(kills)

func on_body_entered(body: Node2D) -> void:
		if body.has_method("take_dmg_plr"):
			body.take_dmg_plr(dmg)
