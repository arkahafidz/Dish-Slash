extends CharacterBody2D

@onready var KillsLabel: Label = $"../CanvasLayer/KillsLabel"

var player: Node2D
@export var coins_scene: PackedScene = preload("res://tscn/coins.tscn")

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")

func _physics_process(delta: float) -> void:
	if Events.game_running == true:
		if player == null:
			return
		var dir: Vector2 = global_position.direction_to(player.global_position)
		velocity = dir * Events.enemy_walkspeed
		move_and_slide()

func take_dmg(amount: int) -> void:
	Events.enemy_hp -= amount
	if Events.enemy_hp <= 0: 
		Events.add_kills()
		var coins_new = coins_scene.instantiate()
		coins_new.global_position = global_position
		get_tree().current_scene.add_child(coins_new)
		queue_free()

func on_body_entered(body: Node2D) -> void:
		if body.has_method("take_dmg_plr"):
			body.take_dmg_plr(Events.enemy_dmg)
