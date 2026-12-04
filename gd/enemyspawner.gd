extends Node2D

@export var player: Node2D
@export var timer: float = 0.0
@export var enemy_scene: PackedScene

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")

func _process(delta: float) -> void:
	if player == null:
		return
	timer += delta
	if timer >= 2:
		timer = 0.0
		_spawn_enemy()
		
func _spawn_enemy() -> void:
	var enemy: Node2D = enemy_scene.instantiate()
	enemy.global_position = player.global_position + Vector2([500, -500].pick_random(), [500, -500].pick_random())
	get_tree().current_scene.add_child(enemy)
