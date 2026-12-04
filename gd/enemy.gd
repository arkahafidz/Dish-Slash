extends CharacterBody2D

@export var hp: int = 10
@export var spd: int = 200
@export var dmg: int = 10
@export var kills: int = 0

@onready var KillsLabel: Label = $"../CanvasLayer/KillsLabel"

var player: Node2D

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")

func _physics_process(delta: float) -> void:
	if player == null:
		return
	var dir: Vector2 = global_position.direction_to(player.global_position)
	velocity = dir * spd
	move_and_slide()

func take_dmg(amount: int) -> void:
	hp -= amount
	if hp <= 0: 
		Events.enemy_killed.emit()
		queue_free()

func on_body_entered(body: Node2D) -> void:
		if body.has_method("take_dmg_plr"):
			body.take_dmg_plr(dmg)
