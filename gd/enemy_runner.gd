extends CharacterBody2D

@onready var KillsLabel: Label = $"../CanvasLayer/KillsLabel"

var _enemy_hp: int = Events.enemy_runner_hp

var player: Node2D
@export var coins_scene: PackedScene = preload("res://tscn/coins.tscn")

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")

func _physics_process(delta: float) -> void:
	if Events.game_running == true:
		if player == null:
			return
		var dir: Vector2 = global_position.direction_to(player.global_position)
		velocity = dir * Events.enemy_runner_walkspeed
		move_and_slide()

func take_dmg(amount: int) -> void:
	_enemy_hp -= amount
	modulate = Color.RED
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color.WHITE, 0.15)
	if _enemy_hp <= 0: 
		var coins_new = coins_scene.instantiate()
		coins_new.global_position = global_position
		get_tree().current_scene.add_child(coins_new)
		queue_free()

func on_body_entered(body: Node2D) -> void:
		if body.has_method("take_dmg_plr"):
			body.take_dmg_plr(Events.enemy_runner_dmg)
